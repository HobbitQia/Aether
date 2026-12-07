"""Shared CSV and FU-area accounting for the artifact."""
import ast
from collections import Counter
import csv
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
APPS = ['harris', 'resnet', 'lstm', 'llama']
KERNELS = ['fir','latnrm','fft','dtw','spmv','conv','relu','histogram','mvt','gemm']


def require(condition, detail):
    """Validate input even when Python runs with optimization enabled."""
    if not condition:
        raise ValueError(detail)


def application_configs(path):
    configs = json.loads(Path(path).read_text())
    result = {}
    for cfg in configs:
        app = cfg['app']
        require(app in APPS and app not in result, f'Invalid or duplicate application: {app}')
        for key in ['min_support', 'max_iter']:
            require(type(cfg[key]) is int and cfg[key] > 0, f'{app}: {key} must be a positive integer')
        result[app] = cfg
    return result


def write_csv(path, rows):
    if not rows:
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    fields = list(dict.fromkeys(k for row in rows for k in row))
    with path.open('w') as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader(); w.writerows(rows)


def area_model():
    constants = {}
    for node in ast.parse((ROOT/'data/area_model/fu_model.py').read_text()).body:
        if isinstance(node, ast.Assign):
            constants[node.targets[0].id] = ast.literal_eval(node.value)
    return constants


def fu_cost(fu, constants=None):
    constants = area_model() if constants is None else constants
    if fu in constants['ARCH_FU_COMPOUND']:
        return sum(constants['AREA_SPEC'][op] for op in constants['ARCH_FU_COMPOUND'][fu])
    if fu not in constants['ARCH_FU_AREA']:
        raise ValueError(f'Unpriced FU type: {fu}')
    return constants['AREA_SPEC'][constants['ARCH_FU_AREA'][fu]]


def vector_fus(mapping, constants=None):
    """One dedicated four-lane integer multiply/reduction unit per required PE.

    This is an additive FU estimate shared by a workload's compared designs.
    It does not modify mapping latency or establish RTL support.
    """
    constants = area_model() if constants is None else constants
    result = Counter()
    if mapping is None:
        return result
    for line in mapping.read_text().splitlines():
        op = re.match(r'\s*(?:%[^=\n]+ = )?"?(neura\.[A-Za-z0-9_.]+)\b', line)
        if op and op[1] in constants['VECTOR_OP_FUS']:
            types = re.findall(r'\bvector<([^>]+)>', line)
            if not types or any(t != '4xi32' for t in types):
                raise ValueError(f'Unsupported vector FU type for {op[1]}: {types}')
            result[constants['VECTOR_OP_FUS'][op[1]]] = 1
    return result


def vector_area(mapping):
    constants = area_model()
    return 16 * sum(n * fu_cost(fu, constants) for fu, n in vector_fus(mapping, constants).items())


def area(hardware, mapping=None):
    constants = area_model()
    base = Counter(constants['TILE_FUS'])
    base.update(vector_fus(mapping, constants))
    base_area = 16*sum(n*fu_cost(fu, constants) for fu,n in base.items())
    extra = 0
    for template in json.loads(hardware.read_text())['hardware_configuration']['hardware_templates']:
        ops = [f['op_type'].removeprefix('neura.') for f in template['functional_units']]
        counts = Counter(constants['NEURA_OP_TO_BASELINE_FU'].get(op, op) for op in ops)
        for fu, n in counts.items():
            if fu in constants['VECTOR_OP_FUS'].values() and not base[fu]:
                raise ValueError(f'Vector FU {fu} requires its workload mapping for area normalization')
            extra += max(0,n-base[fu])*fu_cost(fu, constants)
    return base_area+16*extra
