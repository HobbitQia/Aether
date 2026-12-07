#!/usr/bin/env python3
"""Independently check periodic template exclusivity and tile port events."""
import argparse
from common import require
import json
from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from primitives import account
from metrics import INTEGER, TILE, parse


def check(mapping, hardware):
    text = mapping.read_text()
    records = parse(text)
    _, ops = account(text)
    lines = text.splitlines()
    templates = json.loads(hardware.read_text())["hardware_configuration"]["hardware_templates"]
    supported = {t["template_id"]: set(t["supported_single_ops"]) |
                 {p["name"] for p in t["supported_composite_ops"]} for t in templates}
    occupied, starts, ends = {}, {}, {}
    for ordinal, op in enumerate(ops):
        line = lines[op["source_line"] - 1]
        if op["operation"] == "neura.fused_op":
            name = re.search(r'pattern_name\s*=\s*"([^"]+)"', line)[1]
            arity = re.match(r'\s*%[^\s:=]+(?::(\d+))?\s*=', line)
            result_count = int(arity[1] or 1) if arity else 0
            indent = len(line) - len(line.lstrip())
            line = next(l for l in lines[op["source_line"]:] if l.startswith(" " * indent + "})"))
        else:
            name = op["operation"]
        attrs = dict((k, int(v)) for k, v in INTEGER.findall(line))
        tid = attrs["template_id"]
        start = attrs["template_start"]
        require(name in supported[tid], (name, tid, "unsupported binding"))
        locs = [dict((k, int(v)) for k, v in INTEGER.findall(m[0])) for m in TILE.finditer(line)]
        tile = locs[0]["x"], locs[0]["y"]
        require(all((l["x"], l["y"]) == tile for l in locs), 'all((l["x"], l["y"]) == tile for l in locs)')
        require([l["time_step"] for l in locs] == list(range(start, start + len(locs))), '[l["time_step"] for l in locs] == list(range(start, start + len(locs)))')
        outputs = re.search(r'template_output_cycles\s*=\s*array<i32:\s*([^>]+)>', line)
        require(outputs, (ordinal, "missing output events"))
        output_cycles = [int(v.strip()) for v in outputs[1].split(",")]
        require(all(start <= c < start + len(locs) for c in output_cycles), 'all(start <= c < start + len(locs) for c in output_cycles)')
        if op["operation"] == "neura.fused_op" and 'result_output_cycles' in line:
            offsets = re.search(r'result_output_cycles\s*=\s*array<i32:\s*([^>]+)>', line)
            offsets = [int(v.strip()) for v in offsets[1].split(',')]
            require(len(offsets) == result_count, 'len(offsets) == result_count')
            require(sorted(set(start + v for v in offsets)) == sorted(output_cycles), 'sorted(set(start + v for v in offsets)) == sorted(output_cycles)')
            plan = next(p for t in templates if t['template_id'] == tid
                        for p in t['pattern_execution_plans'] if p['pattern_name'] == name)
            require(plan['result_output_cycles'] == offsets, "plan['result_output_cycles'] == offsets")
        ii = records[op["region"]]["ii"]
        require(len(locs) <= ii, (ordinal, "self overlap"))
        key = op["region"], *tile
        for loc in locs:
            k = *key, tid, loc["time_step"] % ii
            require(k not in occupied, (ordinal, occupied.get(k), "template conflict", k))
            occupied[k] = ordinal
        k = *key, start % ii
        require(k not in starts, (ordinal, starts.get(k), "input conflict", k))
        starts[k] = ordinal
        for cycle in output_cycles:
            k = *key, cycle % ii
            require(k not in ends, (ordinal, ends.get(k), "output conflict", k))
            ends[k] = ordinal
    return dict(kernels=len(records), checked_operations=len(ops),
                template_reservations=len(occupied), input_events=len(starts), output_events=len(ends))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("mapping", type=Path)
    p.add_argument("hardware", type=Path)
    args = p.parse_args()
    print(json.dumps(check(args.mapping, args.hardware), indent=2))
