// Periodic non-pipelined template and independent tile input/output ports.
#ifndef NEURA_TEMPLATE_RESERVATION_H
#define NEURA_TEMPLATE_RESERVATION_H
#include <set>
#include <vector>

namespace mlir::neura {
struct TemplateReservation {
  int template_id;
  int start;
  int latency;
  std::vector<int> outputs; // offsets from start, one event per output cycle
};

inline int moduloCycle(int cycle, int ii) {
  return (cycle % ii + ii) % ii;
}

inline bool canReserveTemplate(const TemplateReservation &candidate,
                               const std::vector<TemplateReservation> &existing,
                               int ii, bool exclusive = false) {
  // A non-pipelined template cannot overlap its next iteration, even when
  // the current MRRG contains no previously placed operations.
  if (ii <= 0 || candidate.latency <= 0 || candidate.latency > ii)
    return false;
  std::set<int> window, outputs;
  for (int dt = 0; dt < candidate.latency; ++dt)
    window.insert(moduloCycle(candidate.start + dt, ii));
  for (int dt : candidate.outputs) {
    if (dt < 0 || dt >= candidate.latency ||
        !outputs.insert(moduloCycle(candidate.start + dt, ii)).second)
      return false;
  }
  for (const auto &other : existing) {
    if (moduloCycle(candidate.start, ii) == moduloCycle(other.start, ii))
      return false;
    for (int dt : other.outputs)
      if (outputs.count(moduloCycle(other.start + dt, ii)))
        return false;
    if (exclusive || candidate.template_id == other.template_id)
      for (int dt = 0; dt < other.latency; ++dt)
        if (window.count(moduloCycle(other.start + dt, ii)))
          return false;
  }
  return true;
}
} // namespace mlir::neura
#endif
