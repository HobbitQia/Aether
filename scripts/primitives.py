#!/usr/bin/env python3
"""Count mapped primitive operations and scheduled PE-cycle capacity."""

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import statistics
import tarfile

OP = re.compile(r'^\s*(?:%[^=\n]+ = )?"?(neura\.[A-Za-z0-9_.]+)\b', re.M)
VIRTUAL = {"neura.reserve", "neura.ctrl_mov", "neura.data_mov", "neura.yield"}
from metrics import INTEGER, TILE, parse


def account(text, shape=(4, 4)):
    records = parse(text, shape)
    lines = text.splitlines()
    totals = Counter()
    operations = []
    for region, record in enumerate(records):
        fused = None
        primitives = 0

        def add_operation(name, start, mapping_line, weight):
            locs = [dict((k, int(v)) for k, v in INTEGER.findall(m[0]))
                    for m in TILE.finditer(mapping_line)]
            if not locs:
                raise ValueError(f"Unmapped compute operation at line {start}: {name}")
            identities = [(loc["x"], loc["y"], loc["time_step"]) for loc in locs]
            if len(set(identities)) != len(identities):
                raise ValueError(f"Duplicate location within one operation at line {start}")
            latency_match = re.search(r"\blatency\s*=\s*(\d+)", mapping_line)
            latency = int(latency_match[1]) if latency_match else 1
            if latency != len(locs):
                raise ValueError(f"Latency/location count mismatch at line {start}")
            operations.append(dict(region=region, source_line=start, operation=name,
                ii=record["ii"], trip_count=record["trip_count"],
                primitive_weight=weight, reserved_cycles=len(locs)))
            totals["operation_reservations"] += len(locs) * record["trip_count"]
            totals["primitive_operations"] += weight * record["trip_count"]
            totals["primitive_weighted_reservations"] += weight * len(locs) * record["trip_count"]

        for number in range(record["line"], len(lines)):
            line = lines[number]
            if re.match(r"^\s{" + str(record["indent"]) + r"}\}", line):
                break
            match = OP.match(line)
            name = match[1] if match else None
            if name == "neura.fused_op":
                if fused:
                    raise ValueError("Nested fused containers require explicit recursive accounting")
                fused = (number + 1, len(line) - len(line.lstrip()))
                primitives = 0
            elif fused and line.startswith(" " * fused[1] + "})"):
                if not primitives:
                    raise ValueError("Empty fused compute operation")
                add_operation("neura.fused_op", fused[0], line, primitives)
                fused = None
            elif fused:
                if name and name not in VIRTUAL:
                    primitives += 1
            elif name and name not in VIRTUAL:
                add_operation(name, number + 1, line, 1)
        if fused:
            raise ValueError("Unclosed fused operation")
        totals["occupied_pe_cycles"] += len(record["slots"]) * record["trip_count"]
        totals["denominator_pe_cycles"] += shape[0] * shape[1] * record["latency"]
    expected_raw = sum(r["raw_tile_records"] * r["trip_count"] for r in records)
    if totals["operation_reservations"] != expected_raw:
        raise ValueError("Operation-aware parser differs from independent tile-location count")
    denominator = totals["denominator_pe_cycles"]
    return dict(totals,
        pe_occupancy_pct=100 * totals["occupied_pe_cycles"] / denominator,
        reservation_density=totals["operation_reservations"] / denominator,
        primitive_density=totals["primitive_operations"] / denominator,
        weighted_reservation_density=totals["primitive_weighted_reservations"] / denominator), operations

