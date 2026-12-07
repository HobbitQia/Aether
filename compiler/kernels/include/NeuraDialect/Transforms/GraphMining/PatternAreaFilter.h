// Per-candidate area filtering for the camera-ready artifact.
// All costs and the baseline reference must be supplied explicitly.
#ifndef NEURA_PATTERN_AREA_FILTER_H
#define NEURA_PATTERN_AREA_FILTER_H

#include "mlir/IR/Operation.h"
#include "llvm/Support/JSON.h"
#include "llvm/Support/MemoryBuffer.h"
#include <cmath>
#include <map>
#include <string>
#include <vector>

namespace mlir::neura {
class PatternAreaFilter {
public:
  bool load(llvm::StringRef path, Operation *diagnostic) {
    auto buffer = llvm::MemoryBuffer::getFile(path);
    if (!buffer) {
      diagnostic->emitError("cannot read area-cost-spec: ") << path;
      return false;
    }
    auto parsed = llvm::json::parse(buffer.get()->getBuffer());
    if (!parsed) {
      diagnostic->emitError("invalid area-cost-spec JSON: ")
          << llvm::toString(parsed.takeError());
      return false;
    }
    auto *object = parsed->getAsObject();
    if (!object) {
      diagnostic->emitError("area-cost-spec must be a JSON object");
      return false;
    }
    auto base = object->getNumber("baseline_fu_area");
    auto extra = object->getNumber("max_extra_area");
    auto unit = object->getString("area_unit");
    auto *ops = object->getObject("operations");
    if (!base || !extra || !unit || unit->empty() || !ops || ops->empty() ||
        !std::isfinite(*base) || *base <= 0 ||
        !std::isfinite(*extra) || *extra < 0) {
      diagnostic->emitError("area-cost-spec requires positive baseline_fu_area, "
                            "nonnegative max_extra_area, area_unit and operations");
      return false;
    }
    baseline = *base;
    allowance = *extra;
    for (const auto &entry : *ops) {
      auto area = entry.second.getAsNumber();
      if (!area || !std::isfinite(*area) || *area < 0) {
        diagnostic->emitError("invalid operation area for ") << entry.first.str();
        return false;
      }
      costs[entry.first.str()] = *area;
    }
    return true;
  }

  bool accepts(const std::vector<Operation *> &operations) {
    double area = 0;
    for (Operation *op : operations)
      area += cost(op);
    // Fused wrappers have no additional FU cost; their primitive operations
    // are counted recursively exactly once, including repeated operations.
    bool accepted = !invalid && area - baseline <= allowance;
    llvm::errs() << "[area-filter] area=" << area
                 << " extra=" << area - baseline << " limit=" << allowance
                 << " accepted=" << accepted << "\n";
    return accepted;
  }

  bool failed() const { return invalid; }

private:
  double cost(Operation *op) {
    auto name = op->getName().getStringRef();
    if (name == "neura.yield")
      return 0;
    if (name == "neura.fused_op") {
      double sum = 0;
      for (Region &region : op->getRegions())
        for (Block &block : region)
          for (Operation &child : block)
            sum += cost(&child);
      return sum;
    }
    auto it = costs.find(name.str());
    if (it == costs.end()) {
      op->emitError("area-cost-spec has no characterized cost for ") << name;
      invalid = true;
      return 0;
    }
    return it->second;
  }
  std::map<std::string, double> costs;
  double baseline = 0, allowance = 0;
  bool invalid = false;
};
} // namespace mlir::neura
#endif
