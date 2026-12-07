#!/usr/bin/env python3
"""Recompute the selected figures from saved or freshly generated mappings."""
import argparse
import csv
import gzip
import json
from pathlib import Path
import re
import statistics
from common import ROOT, APPS, KERNELS, area, write_csv
from metrics import read
from primitives import account


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--fresh',type=Path)
    p.add_argument('--output',type=Path,default=ROOT/'results/tables')
    p.add_argument('--figures',nargs='+',choices=['7','8','9','12'],default=['7','8','9','12'])
    args=p.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    constants=json.loads((ROOT/'config/area_constants.json').read_text());base=constants['baseline_area']
    summary={};checks=[]
    def check(row,expected,fields):
        for key in fields:
            if abs(float(row[key])-float(expected[key]))>1e-8:
                raise ValueError(f"Mismatch {row}: {key}, expected {expected[key]}")
        checks.append(dict(figure=row.get('figure'),workload=row.get('kernel',row.get('app')),method=row.get('method',row.get('stage')),matched=True))
    if '7' in args.figures:
        rows=[];controls=[]
        reference=list(csv.DictReader((ROOT/'reference/figure7.csv').open()))
        for ref in reference:
            k,method=ref['kernel'],ref['method'];directory=ROOT/f'data/figure7/{k}/{method}'
            if args.fresh and method=='Aether':directory=args.fresh/'figure7'/k/method
            mapping=directory/'mapped.mlir';metrics=read(mapping);counts,_=account(mapping.read_text())
            baseline=read(ROOT/f'data/figure7/{k}/baseline/mapped.mlir')['ii']
            design=area(directory/'hardware.json') if method in ['Aether','APEX'] else constants['plaid_area'] if method=='Plaid' else base
            row=dict(figure=7,kernel=k,method=method,uf=int(ref['uf']),ii=metrics['ii'],baseline_ii=baseline,
                speedup=baseline/metrics['ii'],ae=baseline/metrics['ii']*base/design,area=design,
                utilization_pct=min(100,100*counts['primitive_density']),raw_utilization_pct=100*counts['primitive_density'])
            check(row,ref,['ii','baseline_ii','speedup','ae','area','utilization_pct','raw_utilization_pct']);rows.append(row)
        for k in KERNELS:
            mapping=ROOT/f'data/figure7/{k}/baseline/mapped.mlir';counts,_=account(mapping.read_text())
            controls.append(dict(kernel=k,ii=read(mapping)['ii'],utilization_pct=min(100,100*counts['primitive_density'])))
        write_csv(out/'figure7.csv',rows);write_csv(out/'figure7_homogeneous.csv',controls)
        summary['figure7']={key:statistics.mean(r[key] for r in rows if r['method']=='Aether') for key in ['speedup','ae','utilization_pct']}
    if set(args.figures)&{'8','9'}:
        rows=[];reference={(r['app'],r['stage']):r for r in csv.DictReader((ROOT/'reference/figure9.csv').open())}
        data=args.fresh/'figure9' if args.fresh else ROOT/'data/figure9'
        for app in APPS:
            baseline=read(ROOT/f'data/figure8/{app}/baseline/kernel_mapped.mlir')['cycles']
            for stage in ['DFG','+FU','Full_on']:
                d=data/app/stage.replace('+','plus_');mapping=d/'mapped.mlir'
                cycles=read(mapping)['cycles'];counts,_=account(mapping.read_text());design=area(d/'hardware.json')
                row=dict(figure=9,app=app,stage=stage,cycles=cycles,baseline_cycles=baseline,area=design,
                    speedup=baseline/cycles,ae=baseline/cycles*base/design,
                    utilization_pct=min(100,100*counts['primitive_density']))
                check(row,reference[app,stage],['cycles','speedup','ae','area','utilization_pct']);rows.append(row)
        if '9' in args.figures:write_csv(out/'figure9.csv',rows)
        summary['figure9']={stage:{key:statistics.mean(r[key] for r in rows if r['stage']==stage) for key in ['speedup','ae','utilization_pct']} for stage in ['DFG','+FU','Full_on']}
        if '8' in args.figures:
            comparisons=list(csv.DictReader((ROOT/'data/figure8/comparisons.csv').open()))
            f8=[dict(figure=8,app=r['app'],method='Aether',**{k:r[k] for k in ['speedup','ae','utilization_pct']},source='mapped application') for r in rows if r['stage']=='Full_on']
            f8 += [dict(figure=8,app=r['app'],method=r['method'],**{k:float(r[k]) for k in ['speedup','ae','utilization_pct']},source=r['source']) for r in comparisons]
            write_csv(out/'figure8.csv',f8);summary['figure8']=summary['figure9']['Full_on']
    if '12' in args.figures:
        header=''
        with gzip.open(ROOT/'data/figure12/cgra.def.gz','rt') as f:
            for line in f:
                header+=line
                if line.startswith('DIEAREA'):break
        unit=int(re.search(r'UNITS DISTANCE MICRONS (\d+)',header)[1])
        x0,y0,x1,y1=map(int,re.findall(r'\d+',re.search(r'DIEAREA ([^;]+)',header)[1]))
        result=dict(die_area_um2=(x1-x0)*(y1-y0)/unit**2,layout='data/figure12/layout.pdf',geometry='data/figure12/cgra.def.gz')
        assert abs(result['die_area_um2']-306701.0)<.051
        (out/'figure12.json').write_text(json.dumps(result,indent=2)+'\n');summary['figure12']=result
    (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
    (out/'checks.json').write_text(json.dumps(dict(passed=True,checks=checks),indent=2)+'\n')
    print(json.dumps(summary,indent=2))


if __name__=='__main__':main()
