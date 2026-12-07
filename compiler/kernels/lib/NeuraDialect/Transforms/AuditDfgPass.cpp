// Structural audit of primitive operations and their SSA dependencies.
// Fused boundaries are transparent, so before/after fingerprints must match.
#include "NeuraDialect/NeuraOps.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Pass/Pass.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/Support/FileSystem.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Support/xxhash.h"
#include <map>
#include <string>

using namespace mlir;
namespace {
struct AuditDfgPass : public PassWrapper<AuditDfgPass, OperationPass<ModuleOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(AuditDfgPass)
  AuditDfgPass() = default;
  AuditDfgPass(const AuditDfgPass &pass) : PassWrapper(pass) {}
  Option<std::string> output{*this, "output", llvm::cl::desc("Fingerprint report"), llvm::cl::init("")};
  StringRef getArgument() const override { return "audit-dfg"; }
  StringRef getDescription() const override { return "Fingerprint primitive SSA graphs across fusion boundaries"; }
  llvm::DenseMap<Value, uint64_t> values;
  llvm::DenseMap<Operation *, uint64_t> operations;
  llvm::DenseMap<Block *, std::string> blockIds;

  uint64_t valueHash(Value value) {
    auto found = values.find(value);
    if (found != values.end()) return found->second;
    uint64_t hash;
    if (auto arg = dyn_cast<BlockArgument>(value)) {
      Operation *parent = arg.getOwner()->getParentOp();
      if (parent->getName().getStringRef() == "neura.fused_op") {
        hash = valueHash(parent->getOperand(arg.getArgNumber()));
      } else {
        std::string token = blockIds[arg.getOwner()] + ":arg" + std::to_string(arg.getArgNumber());
        hash = llvm::xxHash64(token);
      }
    } else {
      auto result = cast<OpResult>(value);
      Operation *op = result.getOwner();
      if (op->getName().getStringRef() == "neura.fused_op") {
        Operation *yield = op->getRegion(0).front().getTerminator();
        hash = valueHash(yield->getOperand(result.getResultNumber()));
      } else {
        std::string type;
        llvm::raw_string_ostream stream(type);
        value.getType().print(stream);
        hash = llvm::xxHash64(std::to_string(opHash(op)) + ":" +
                            std::to_string(result.getResultNumber()) + ":" + type);
      }
    }
    values[value] = hash;
    return hash;
  }

  uint64_t opHash(Operation *op) {
    auto found = operations.find(op);
    if (found != operations.end()) return found->second;
    std::string token;
    llvm::raw_string_ostream stream(token);
    stream << op->getName().getStringRef() << "|";
    for (NamedAttribute attr : op->getAttrs()) {
      StringRef name = attr.getName().strref();
      if (name == "latency" || name == "mapping" || name == "compiled_ii") continue;
      stream << name << "=";
      attr.getValue().print(stream);
      stream << "|";
    }
    for (Value operand : op->getOperands()) stream << valueHash(operand) << ",";
    for (Type type : op->getResultTypes()) { stream << "|"; type.print(stream); }
    uint64_t hash = llvm::xxHash64(token);
    operations[op] = hash;
    return hash;
  }

  void runOnOperation() override {
    values.clear(); operations.clear(); blockIds.clear();
    unsigned block = 0;
    getOperation().walk([&](Operation *op) {
      for (Region &region : op->getRegions()) for (Block &body : region)
        blockIds[&body] = "block" + std::to_string(block++);
    });
    // Stable identities for external inputs, independent of inserted fused regions.
    unsigned kernel = 0;
    getOperation().walk([&](func::FuncOp function) {
      unsigned index = 0;
      for (Block &body : function.getBody()) blockIds[&body] = function.getName().str() + ":function" + std::to_string(index++);
    });
    getOperation().walk([&](Operation *op) {
      if (op->getName().getStringRef() == "neura.kernel") {
        unsigned index = 0;
        for (Region &region : op->getRegions()) for (Block &body : region)
          blockIds[&body] = "kernel" + std::to_string(kernel) + ":block" + std::to_string(index++);
        ++kernel;
      }
    });
    std::map<std::pair<std::string, uint64_t>, unsigned> histogram;
    getOperation().walk([&](Operation *op) {
      StringRef name = op->getName().getStringRef();
      if (!name.starts_with("neura.") || op->getNumRegions() ||
          name == "neura.yield" || name == "neura.reserve") return;
      ++histogram[{name.str(), opHash(op)}];
    });
    std::error_code error;
    llvm::raw_fd_ostream file(output.getValue(), error, llvm::sys::fs::OF_Text);
    if (error) { getOperation().emitError("cannot write audit report"); signalPassFailure(); return; }
    for (const auto &[key, count] : histogram)
      file << key.first << "\t" << key.second << "\t" << count << "\n";
  }
};
}
namespace mlir::neura {
std::unique_ptr<Pass> createAuditDfgPass() { return std::make_unique<AuditDfgPass>(); }
}
