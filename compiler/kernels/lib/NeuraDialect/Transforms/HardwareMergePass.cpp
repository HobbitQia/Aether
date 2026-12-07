//===- HardwareMergePass.cpp - Hardware Template Merging Pass -------------===//
//
// This pass maximizes pattern coverage with minimum hardware cost by merging
// patterns into shared hardware templates. It uses a Functional Unit (FU)
// based design where each FU executes exactly one operation type. The pass
// generates optimized FU connections with transitive reduction and creates
// execution plans for parallel execution stages.
//
//===----------------------------------------------------------------------===//

#include "NeuraDialect/Transforms/GraphMining/HardwareTemplate.h"
#include "mlir/Pass/Pass.h"
#include <vector>
#include <set>

using namespace mlir;
using namespace mlir::neura;

#define GEN_PASS_DEF_HARDWAREMERGE
#include "NeuraDialect/NeuraPasses.h.inc"

namespace {

struct HardwareMergePass
    : public PassWrapper<HardwareMergePass, OperationPass<ModuleOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(HardwareMergePass)
  
  HardwareMergePass() = default;
  HardwareMergePass(const HardwareMergePass &pass)
      : PassWrapper<HardwareMergePass, OperationPass<ModuleOp>>(pass) {}
  
  StringRef getArgument() const override { return "hardware-merge"; }
  StringRef getDescription() const override {
    return "Merges hardware templates with bypass support.";
  }
  
  Option<std::string> outputFile{*this, "output", 
    llvm::cl::desc("Output JSON file path"), llvm::cl::init("hardware_config.json")};
  Option<std::string> consolidation{*this, "consolidation",
    llvm::cl::desc("aether (default) or dedicated (one template per pattern)"),
    llvm::cl::init("aether")};
  Option<std::string> costSpec{*this, "cost-spec",
    llvm::cl::desc("Characterized FU costs, using the mining area-cost-spec operations table"),
    llvm::cl::init("")};
  
  // Runs the hardware merge pass on the module.
  void runOnOperation() override {
    std::vector<HardwarePattern> patterns;
    std::vector<HardwareTemplate> templates;
    OperationCostModel cost_model;
    if (!costSpec.getValue().empty() && !cost_model.load(costSpec.getValue(), getOperation())) {
      signalPassFailure();
      return;
    }
    
    extract_patterns(getOperation(), patterns, cost_model);
    if (!cost_model.missingCosts().empty()) {
      for (const auto &name : cost_model.missingCosts())
        getOperation().emitError("template cost-spec missing characterized operation: ") << name;
      signalPassFailure();
      return;
    }
    
    std::set<std::string> all_standalone_ops;
    extract_all_standalone_ops(getOperation(), all_standalone_ops);
    
    if (consolidation == "aether") {
      create_hardware_templates(patterns, templates, cost_model);
    } else if (consolidation == "dedicated") {
      for (const auto &pattern : patterns) {
        HardwareTemplate tmpl(templates.size());
        std::vector<int> mapping;
        for (const auto &op : pattern.ops)
          mapping.push_back(tmpl.add_fu(op));
        tmpl.apply_mapping(pattern, mapping);
        templates.push_back(tmpl);
      }
    } else {
      getOperation().emitError("unknown consolidation policy: ") << consolidation;
      signalPassFailure();
      return;
    }

    // Keep standalone base FUs explicit. An operation absent from all mined
    // patterns (e.g. LLaMA's scalar div) still needs a physical resource in the
    // catalog; missing entries must not silently bypass template conflicts.
    for (const auto &op : all_standalone_ops) {
      bool supported = false;
      for (const auto &tmpl : templates)
        for (const auto &fu : tmpl.fus)
          supported |= HardwareTemplate::compatible(fu.op_type, op);
      if (!supported) {
        HardwareTemplate base(templates.size());
        base.add_fu(op);
        templates.push_back(base);
      }
    }
    
    generate_optimized_connections(patterns, templates);
    
    std::vector<PatternExecutionPlan> execution_plans;
    generate_execution_plans(patterns, templates, execution_plans);
    
    std::set<std::string> all_dfg_ops = all_standalone_ops;
    for (const auto& p : patterns) {
      for (const auto& op : p.ops) {
        all_dfg_ops.insert(op);
      }
    }
    
    std::vector<TemplateSupportedOps> supported_ops;
    collect_supported_operations(patterns, templates, all_dfg_ops, supported_ops);
    
    write_hardware_config_json(outputFile.getValue(), patterns, templates, cost_model, execution_plans, supported_ops);
  }
};

} // namespace

namespace mlir::neura {
// Creates an instance of the hardware merge pass.
std::unique_ptr<Pass> createHardwareMergePass() {
  return std::make_unique<HardwareMergePass>();
}
} // namespace mlir::neura
