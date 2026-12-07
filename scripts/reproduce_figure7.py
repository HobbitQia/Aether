#!/usr/bin/env python3
"""Compile the ten selected C kernels and reproduce Figure 7 Aether mappings."""
import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from common import ROOT


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--jobs',type=int,default=4)
    p.add_argument('--timeout',type=int,default=240)
    args=p.parse_args()
    if args.jobs < 1 or args.timeout < 1:
        p.error('--jobs and --timeout must be positive integers')
    out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
    configs=json.loads((ROOT/'config/figure7.json').read_text())
    opt=ROOT/'bin/kernel-opt';arch=ROOT/'config/kernel_architecture.yaml'
    manifest=dict(compiler_sha256=hashlib.sha256(opt.read_bytes()).hexdigest(),cases=[],input='C source',status='running')

    def case(cfg):
        k=cfg['kernel'];d=out/'figure7'/k/'Aether';d.mkdir(parents=True)
        commands=[]
        def execute(argv,label):
            argv=list(map(str,argv));record=dict(argv=argv,step=label)
            commands.append(record);start=time.monotonic()
            try:
                with (d/(label+'.log')).open('w') as log:
                    r=subprocess.run(argv,cwd=d,stdout=log,stderr=subprocess.STDOUT,timeout=args.timeout)
                record['exit_code']=r.returncode
                if r.returncode:raise RuntimeError(f'{k}: {label} failed')
            finally:
                record['seconds']=time.monotonic()-start
                (d/'commands.json').write_text(json.dumps(commands,indent=2)+'\n')
        def compile(inp,dest,flags,label):
            execute([opt,inp,*flags,'--verify-each=true','-o',dest],label)
        source=ROOT/f'data/figure7/{k}/kernel.c'
        execute([ROOT/'bin/clang14/clang++','-x','c++','-S','-emit-llvm','-O3','-fno-unroll-loops','-fno-vectorize',source,'-o',d/'kernel.ll'],'clang')
        execute([ROOT/'bin/mlir-translate','--import-llvm',d/'kernel.ll','-o',d/'kernel.mlir'],'import')
        compile(d/'kernel.mlir',d/'before.mlir',[f'--architecture-spec={arch}','--assign-accelerator','--lower-llvm-to-neura','--promote-input-arg-to-const','--canonicalize-return','--canonicalize-cast','--canonicalize-live-in','--leverage-predicated-value','--fold-constant'],'lower')
        compile(d/'before.mlir',d/'input.mlir',[f'--architecture-spec={arch}','--transform-ctrl-to-data-flow','--fold-constant'],'dataflow')
        compile(d/'input.mlir',d/'fused.mlir',[f"--iter-merge-pattern=min-support={cfg['min_support']} max-iter={cfg['max_iter']} area-cost-spec={ROOT/'config/area_model.json'}"],'mine')
        compile(d/'fused.mlir',d/'catalog.mlir',['--normalize-hardware-catalog'],'catalog')
        (d/'fused.mlir').write_bytes((d/'catalog.mlir').read_bytes())
        hw=d/'hardware.json'
        compile(d/'fused.mlir',d/'hardware.mlir',[f"--hardware-merge=output={hw} cost-spec={ROOT/'config/area_model.json'}"],'hardware')
        execute([sys.executable,ROOT/'scripts/legacy_latency.py',d/'fused.mlir','-o',d/'latency.yaml'],'latency')
        compile(d/'hardware.mlir',d/'latency.mlir',['--init-exec-latency',f"--latency-spec={d/'latency.yaml'}"],'assign_latency')
        compile(d/'latency.mlir',d/'data_mov.mlir',['--insert-data-mov'],'data_mov')
        compile(d/'data_mov.mlir',d/'mapped.mlir',[f'--architecture-spec={arch}',f'--map-to-accelerator=mapping-strategy=heuristic backtrack-config=customized tile-sharing-mode=inclusive hardware-config={hw}'],'map')
        execute([sys.executable,ROOT/'scripts/check_schedule.py',d/'mapped.mlir',hw],'check_schedule')
        return dict(**cfg,status='mapped',source_sha256=hashlib.sha256(source.read_bytes()).hexdigest())
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for f in as_completed([pool.submit(case,c) for c in configs]):
            r=f.result();manifest['cases'].append(r)
            (out/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
            print(r['kernel'],'mapped',flush=True)
    manifest['status']='completed'
    (out/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
    subprocess.run([sys.executable,ROOT/'scripts/recount.py','--fresh',out,'--output',out/'tables','--figures','7'],check=True)


if __name__=='__main__':main()
