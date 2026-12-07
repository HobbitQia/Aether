#!/usr/bin/env python3
"""Validate stage mappings and application task semantics."""
import argparse
from common import require
import json
from pathlib import Path
from common import APPS
from check_schedule import check
from check_task_semantics import run
from reference_apps import reference


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('data',type=Path);args=p.parse_args()
    checks=[]
    for app in APPS:
        for stage in ['DFG','plus_FU','Full_on']:
            d=args.data/app/stage;checks.append(dict(app=app,stage=stage,**check(d/'mapped.mlir',d/'hardware.json')))
        off=args.data/app/'fusion_off.mlir';on=args.data/app/'fusion_on.mlir'
        if app=='resnet':require(off.read_bytes()==on.read_bytes(), 'off.read_bytes()==on.read_bytes()')
        else:
            for seed in range(8):require(run(off,seed)==run(on,seed)==reference(app,seed), (app,seed))
        print(app,'schedule and task checks passed',flush=True)
    (args.data.parent/'application_checks.json').write_text(json.dumps(dict(passed=True,mappings=checks),indent=2)+'\n')


if __name__=='__main__':main()
