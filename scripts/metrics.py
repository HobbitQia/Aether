"""Static schedule accounting for the archived Neura textual IR.

This is not an RTL execution measurement. An occupied tile-phase is counted
once even if inclusive execution puts several operations in that phase.
The application estimate is sum(II * trip_count), excluding fill/drain.
"""

import math
import re

INTEGER = re.compile(r"\b(\w+)\s*=\s*(-?\d+)\s*:")
TILE = re.compile(r'\{[^{}]*resource\s*=\s*"tile"[^{}]*\}')
FUNCTION = re.compile(r"^\s*func\.func @([^ (]+)\(")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def parse(text, shape=(4, 4)):
    """Accept mapped function IR (Fig. 7/11) or neura.kernel IR (Fig. 8).

    The latter uses the archived serial loop-counter convention. A missing
    mapping or nonpositive trip count is an error, never a baseline fallback.
    """
    records, pending = [], []
    current, function = None, None
    kernel_form = bool(re.search(r"^\s*neura\.kernel\b", text, re.M))
    for number, line in enumerate(text.splitlines(), 1):
        values = {k: int(v) for k, v in INTEGER.findall(line)}
        fm = FUNCTION.match(line)
        if fm:
            require(current is None, f"Unclosed mapped region at line {number}")
            function, pending = fm[1], []
        if kernel_form and "taskflow.counter" in line:
            require(all(k in values for k in ("lower_bound", "upper_bound", "step")),
                    f"Unsupported dynamic loop counter at line {number}")
            lo, hi, step = (values[k] for k in ("lower_bound", "upper_bound", "step"))
            require(step > 0 and hi > lo, f"Nonpositive loop extent at line {number}")
            pending.append((hi - lo + step - 1) // step)
        start = (bool(re.match(r"^\s*neura\.kernel\b", line)) if kernel_form
                 else bool(fm and 'accelerator = "neura"' in line))
        if start:
            require(current is None, f"Nested mapped region at line {number}")
            require(all(k in values for k in ("compiled_ii", "x_tiles", "y_tiles")),
                    f"Unmapped region at line {number}")
            require((values["x_tiles"], values["y_tiles"]) == tuple(shape),
                    f"Array shape differs from {shape} at line {number}")
            require(values["compiled_ii"] > 0, "II must be positive")
            current = dict(function=function, ii=values["compiled_ii"],
                           trip_count=math.prod(pending) if kernel_form else 1,
                           tiles=set(), slots=set(), raw_tile_records=0,
                           indent=len(line) - len(line.lstrip()), line=number)
            records.append(current)
            pending = []
        elif current and re.match(r"^\s{" + str(current["indent"]) + r"}\}", line):
            current = None
        if current:
            for match in TILE.finditer(line):
                loc = {k: int(v) for k, v in INTEGER.findall(match[0])}
                require(all(k in loc for k in ("x", "y", "time_step")), "Incomplete tile location")
                x, y = loc["x"], loc["y"]
                require(0 <= x < shape[0] and 0 <= y < shape[1], "Tile outside array")
                phase = loc["time_step"] % current["ii"]
                require(loc.get("index_per_ii", phase) == phase, "Inconsistent modulo phase")
                current["tiles"].add((x, y))
                current["slots"].add((x, y, phase))
                current["raw_tile_records"] += 1
    require(current is None and records, "Empty or incomplete mapping")
    for r in records:
        require(r["slots"], "Mapped region has no tile locations")
        r["latency"] = r["ii"] * r["trip_count"]
    return records


def summarize(records, shape=(4, 4)):
    n = math.prod(shape)
    latency = sum(r["latency"] for r in records)
    return {
        "kernels": len(records),
        "cycles": latency,
        "ii": records[0]["ii"] if len(records) == 1 else None,
        "scheduled_tile_util_pct": 100 * sum(
            len(r["slots"]) * r["trip_count"] for r in records) / (n * latency),
        "application_pe_coverage_pct": 100 * len(set().union(*(r["tiles"] for r in records))) / n,
        "raw_record_util_pct": 100 * sum(
            r["raw_tile_records"] * r["trip_count"] for r in records) / (n * latency),
    }


def read(path, shape=(4, 4)):
    return summarize(parse(path.read_text(), shape), shape)

