#!/usr/bin/env python3
"""Run the selected application configurations for Figures 8 and 9."""
import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import json
from pathlib import Path
import shutil
import subprocess
import sys
from common import ROOT, application_configs


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--jobs',type=int,default=4)
    p.add_argument('--timeout',type=int,default=240)
    p.add_argument('--config',type=Path,default=ROOT/'config/applications.json')
    args=p.parse_args()
    if args.jobs < 1 or args.timeout < 1:
        p.error('--jobs and --timeout must be positive integers')
    out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
    configs=list(application_configs(args.config).values())
    def case(cfg):
        app=cfg['app'];commands=[]
        for conservative in [False,True]:
            dest=out/'work'/(app+('-conservative' if conservative else ''))
            dest.parent.mkdir(exist_ok=True)
            unroll=['--uf-vector',*cfg['uf_vector']] if 'uf_vector' in cfg else ['--ufs',cfg['uf']]
            argv=list(map(str,[sys.executable,ROOT/'scripts/application_pipeline.py','--output',dest,'--apps',app,*unroll,'--jobs',1,'--timeout',args.timeout,'--area-cost-spec',ROOT/'config/area_model.json','--template-cost-spec',ROOT/'config/area_model.json','--schedule-outputs','--fusion-execution-model','legacy' if conservative else 'serial','--fusion-semantic-guards','--fusion-max-res-mii',cfg.get('max_res_mii',0),'--fusion-max-fanout',cfg.get('max_fanout',0)]))
            if conservative:argv+=['--stages','Full_on']
            argv+=['--config',str(args.config.resolve())]
            with dest.with_suffix('.log').open('w') as log:subprocess.run(argv,stdout=log,stderr=subprocess.STDOUT,check=True)
            commands.append(argv)
            point=next((dest/app).glob('uf*'))
            rows=json.loads((point/'results.json').read_text())
            if not conservative:
                original=point
                for stage in ['DFG','plus_FU']:
                    d=out/'figure9'/app/stage
                    shutil.copytree(point/stage,d)
                shutil.copy2(point/'fusion_off/task.mlir',out/'figure9'/app/'fusion_off.mlir')
            full=next(r for r in rows if r['stage']=='Full_on')
            if full['status']=='mapped':
                shutil.copytree(point/'Full_on',out/'figure9'/app/'Full_on')
                shutil.copy2(point/'fusion_on/task.mlir',out/'figure9'/app/'fusion_on.mlir')
                (out/'figure9'/app/'commands.json').write_text(json.dumps(commands,indent=2)+'\n')
                return app
        raise RuntimeError(f'{app}: Full mapping failed; see work logs')
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for f in as_completed([pool.submit(case,c) for c in configs]):print(f.result(),'mapped',flush=True)
    subprocess.run([sys.executable,ROOT/'scripts/recount.py','--fresh',out,'--output',out/'tables','--figures','8','9'],check=True)
    subprocess.run([sys.executable,ROOT/'scripts/check_applications.py',out/'figure9'],check=True)


if __name__=='__main__':main()
