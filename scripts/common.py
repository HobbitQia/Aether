"""Shared CSV and FU-area accounting for the artifact."""
import ast
from collections import Counter
import csv
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
APPS = ['harris', 'resnet', 'lstm', 'llama']
KERNELS = ['fir','latnrm','fft','dtw','spmv','conv','relu','histogram','mvt','gemm']


def write_csv(path, rows):
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    fields = list(dict.fromkeys(k for row in rows for k in row))
    with path.open('w') as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader(); w.writerows(rows)


def area(hardware):
    constants = {}
    for node in ast.parse((ROOT/'data/area_model/fu_model.py').read_text()).body:
        if isinstance(node, ast.Assign):
            constants[node.targets[0].id] = ast.literal_eval(node.value)
    def cost(fu):
        if fu in constants['ARCH_FU_COMPOUND']:
            return sum(constants['AREA_SPEC'][op] for op in constants['ARCH_FU_COMPOUND'][fu])
        return constants['AREA_SPEC'].get(constants['ARCH_FU_AREA'].get(fu), 0)
    base = Counter(constants['TILE_FUS'])
    base_area = 16*sum(n*cost(fu) for fu,n in base.items())
    extra = 0
    for template in json.loads(hardware.read_text())['hardware_configuration']['hardware_templates']:
        counts = Counter(constants['NEURA_OP_TO_BASELINE_FU'].get(f['op_type'].split('.')[-1],f['op_type'].split('.')[-1]) for f in template['functional_units'])
        extra += sum(max(0,n-base[fu])*cost(fu) for fu,n in counts.items())
    return base_area+16*extra
