#!/usr/bin/env python3
"""Schedule each fused result on the single output port using archived delays.

The primitive delay table and 1 ns cycle are unchanged. Explicit serialization
can extend template occupancy beyond the old critical-path-only latency.
"""
import argparse
import json
import math
from pathlib import Path
import re
from legacy_latency import get_delay, extract_op_name

VALUE = re.compile(r'%[\w.$]+(?:#\d+)?')


def schedule(text):
    lines = text.splitlines(keepends=True)
    reports = []
    i = 0
    while i < len(lines):
        header = lines[i]
        if '"neura.fused_op"' not in header:
            i += 1
            continue
        indent = len(header) - len(header.lstrip())
        end = next(j for j in range(i + 1, len(lines)) if lines[j].startswith(' ' * indent + '})'))
        ready, yields = {}, None
        for line in lines[i + 1:end]:
            if 'neura.fused_op' in line:
                raise ValueError('Nested fused pattern needs recursive output timing')
            if line.lstrip().startswith('^bb'):
                for value in VALUE.findall(line):
                    ready[value] = 0.0
                continue
            if 'neura.yield' in line:
                yields = VALUE.findall(line.split('results(', 1)[1].split(':', 1)[0])
                continue
            definition = re.match(r'\s*(%[\w.$]+)(?::(\d+))?\s*=\s*(.*)', line)
            if not definition:
                continue
            name = extract_op_name(line)
            if name is None:
                raise ValueError(f'Unknown operation syntax: {line}')
            operands = [v for v in VALUE.findall(definition[3]) if v in ready]
            delay = max((ready[v] for v in operands), default=0) + get_delay(name)
            count = int(definition[2] or 1)
            if count == 1:
                ready[definition[1]] = delay
            else:
                for result in range(count):
                    ready[f'{definition[1]}#{result}'] = delay
        if yields is None or any(v not in ready for v in yields):
            raise ValueError('Missing fused output definition')
        old = int(re.search(r'\blatency\s*=\s*(\d+)', lines[end])[1])
        # Duplicate yielded SSA values can broadcast one committed value.
        earliest = {v: max(0, math.ceil(ready[v] / 1000) - 1) for v in yields}
        assigned, busy = {}, set()
        for value in sorted(earliest, key=lambda v: (earliest[v], yields.index(v))):
            cycle = earliest[value]
            while cycle in busy:
                cycle += 1
            assigned[value] = cycle
            busy.add(cycle)
        outputs = sorted(busy)
        result_cycles = [assigned[v] for v in yields]
        new = max(old, max(outputs, default=0) + 1)
        attrs = ('output_cycles = array<i32: ' + ', '.join(map(str, outputs)) + '>, '
                 'result_output_cycles = array<i32: ' + ', '.join(map(str, result_cycles)) + '>, ')
        if outputs:
            assert 'output_cycles' not in lines[end], 'Output timing already applied'
            lines[end] = re.sub(r'\blatency\s*=\s*\d+\s*:\s*i32',
                               attrs + f'latency = {new} : i32', lines[end], count=1)
        reports.append(dict(pattern=re.search(r'pattern_name\s*=\s*"([^"]+)"', header)[1],
                            outputs=len(yields), old_latency=old, new_latency=new,
                            result_ready_ps=[ready[v] for v in yields],
                            result_output_cycles=result_cycles))
        i = end + 1
    return ''.join(lines), reports


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('input', type=Path)
    p.add_argument('-o', '--output', type=Path, required=True)
    p.add_argument('--hardware', type=Path,
                   help='Record result commit timing in the generated template plans')
    args = p.parse_args()
    text, report = schedule(args.input.read_text())
    args.output.write_text(text)
    args.output.with_suffix('.outputs.json').write_text(json.dumps(report, indent=2) + '\n')
    if args.hardware:
        timing = {}
        for row in report:
            record = dict(execution_latency_cycles=row['new_latency'],
                          result_output_cycles=row['result_output_cycles'],
                          output_cycles=sorted(set(row['result_output_cycles'])))
            if row['pattern'] in timing and timing[row['pattern']] != record:
                raise ValueError('One pattern identity has inconsistent output timing')
            timing[row['pattern']] = record
        hw = json.loads(args.hardware.read_text())
        seen = set()
        for template in hw['hardware_configuration']['hardware_templates']:
            for plan in template['pattern_execution_plans']:
                name = plan['pattern_name']
                plan.update(timing[name])
                seen.add(name)
        assert seen == set(timing), 'Execution plan coverage differs from used patterns'
        args.hardware.write_text(json.dumps(hw, indent=2) + '\n')
