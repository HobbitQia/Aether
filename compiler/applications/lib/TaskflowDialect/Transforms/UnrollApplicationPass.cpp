#include "TaskflowDialect/TaskflowPasses.h"
#include "mlir/Dialect/Affine/IR/AffineOps.h"
#include "mlir/Dialect/Affine/LoopUtils.h"
#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Pass/Pass.h"

using namespace mlir;

namespace {
struct UnrollApplicationPass
    : public PassWrapper<UnrollApplicationPass, OperationPass<func::FuncOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(UnrollApplicationPass)
  UnrollApplicationPass() = default;
  UnrollApplicationPass(const UnrollApplicationPass &pass)
      : PassWrapper<UnrollApplicationPass, OperationPass<func::FuncOp>>(pass) {}
  StringRef getArgument() const override { return "unroll-application"; }
  Option<std::string> factors{*this, "factors", llvm::cl::desc("Comma-separated per-nest unroll factors"), llvm::cl::init("")};

  void getDependentDialects(DialectRegistry &registry) const override {
    registry.insert<affine::AffineDialect, arith::ArithDialect, func::FuncDialect>();
  }

  void runOnOperation() override {
    auto func = getOperation();
    if (func.isExternal())
      return;
    SmallVector<affine::AffineForOp> leaves;
    for (Operation &op : func.getBody().front()) {
      auto root = dyn_cast<affine::AffineForOp>(op);
      if (!root)
        continue;
      SmallVector<affine::AffineForOp> local;
      root.walk([&](affine::AffineForOp loop) {
        bool inner = false;
        loop.getBody()->walk([&](affine::AffineForOp) { inner = true; });
        if (!inner)
          local.push_back(loop);
      });
      if (local.size() != 1) {
        root.emitError("per-nest unrolling requires one innermost affine loop");
        signalPassFailure();
        return;
      }
      leaves.push_back(local[0]);
    }
    SmallVector<StringRef> parts;
    StringRef(factors.getValue()).split(parts, ',');
    SmallVector<unsigned> values;
    for (StringRef part : parts) {
      unsigned value;
      if (part.getAsInteger(10, value) || value == 0) {
        func.emitError("unroll factors must be positive integers");
        signalPassFailure();
        return;
      }
      values.push_back(value);
    }
    if (values.size() != leaves.size()) {
      func.emitError("unroll vector length differs from top-level loop count");
      signalPassFailure();
      return;
    }
    for (auto [loop, factor] : llvm::zip(leaves, values)) {
      if (factor != 1 && failed(affine::loopUnrollByFactor(loop, factor))) {
        signalPassFailure();
        return;
      }
    }
  }
};
} // namespace

std::unique_ptr<Pass> mlir::taskflow::createUnrollApplicationPass() {
  return std::make_unique<UnrollApplicationPass>();
}
