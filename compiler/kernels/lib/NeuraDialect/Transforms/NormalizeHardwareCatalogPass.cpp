// Opt-in normalization: mining rounds reuse IDs, while hardware extraction
// deduplicates by ID. Preserve distinct operand topology and operation types.
#include "NeuraDialect/NeuraOps.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/Builders.h"
#include "mlir/Pass/Pass.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/Support/raw_ostream.h"
#include <map>

using namespace mlir;
namespace {
struct NormalizeHardwareCatalogPass
    : PassWrapper<NormalizeHardwareCatalogPass, OperationPass<ModuleOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(NormalizeHardwareCatalogPass)
  StringRef getArgument() const override { return "normalize-hardware-catalog"; }
  StringRef getDescription() const override {
    return "Assign unique IDs to final hardware pattern structures";
  }
  void runOnOperation() override {
    std::map<std::string, int64_t> ids;
    getOperation().walk([&](neura::FusedOp op) {
      std::string signature;
      llvm::raw_string_ostream stream(signature);
      auto original = op.getPatternName().str();
      stream << original << '|';
      llvm::DenseMap<Value, unsigned> values;
      unsigned next = 0;
      for (BlockArgument arg : op.getBody().front().getArguments())
        values[arg] = next++;
      for (Operation &body : op.getBody().front()) {
        stream << body.getName() << '(';
        for (Value operand : body.getOperands())
          stream << values.lookup(operand) << ':' << operand.getType() << ',';
        stream << ")=>";
        for (Value result : body.getResults()) {
          values[result] = next++;
          stream << result.getType() << ',';
        }
        stream << '|';
      }
      stream.flush();
      auto [it, inserted] = ids.emplace(signature, ids.size());
      int64_t id = it->second;
      op->setAttr("pattern_id", IntegerAttr::get(IntegerType::get(&getContext(), 64), id));
      op->setAttr("pattern_name", StringAttr::get(&getContext(), original + "::catalog_" + std::to_string(id)));
    });
  }
};
} // namespace

namespace mlir::neura {
std::unique_ptr<Pass> createNormalizeHardwareCatalogPass() {
  return std::make_unique<NormalizeHardwareCatalogPass>();
}
} // namespace mlir::neura
