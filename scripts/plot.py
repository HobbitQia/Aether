#!/usr/bin/env python3
"""Generate Figures 7, 8, 9 and 12 using the paper's plot styles."""
import argparse
import csv
from pathlib import Path
import re
import shutil
import subprocess
from common import ROOT, APPS


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--tables',type=Path,default=ROOT/'results/tables')
    p.add_argument('--output',type=Path,default=ROOT/'results/figures')
    p.add_argument('--figures',nargs='+',choices=['7','8','9','12'],default=['7','8','9','12'])
    args=p.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    for number in map(int,args.figures):
        if number==12:
            shutil.copy2(ROOT/'data/figure12/layout.pdf',out/'figure12.pdf');continue
        rows=list(csv.DictReader((args.tables/f'figure{number}.csv').open()))
        text=(ROOT/f'figures/figure{number}_template.tex').read_text()
        methods=['APEX','DSAGEN','Plaid','Aether'] if number!=9 else ['DFG','+FU','Full_on']
        data={(r['kernel'] if number==7 else str(APPS.index(r['app'])+1),r['method'] if number!=9 else r['stage']):r for r in rows}
        def val(label,method,key):
            if label=='hist':label='histogram'
            return float(data[label,method][key])
        index=0
        def bar(m):
            nonlocal index
            method=methods[index//2];key=['speedup','ae'][index%2];index+=1
            return m[1]+re.sub(r'\(([^,()]+),[\d.]+\)',lambda n:f'({n[1]},{val(n[1],method,key):.9f})',m[2])+m[3]
        text=re.sub(r'(\\addplot\[.*?\]\s*coordinates\s*\{)([^}]+)(\};)',bar,text,flags=re.S)
        assert index==len(methods)*2
        shifts=dict(zip([-15,-5,5,15],methods)) if number!=9 else dict(zip([-10,0,10],methods))
        scale=40 if number==7 else 25
        # Marker and connecting-line coordinates, excluding text label anchors.
        pattern=r'(\(\[xshift=(-?\d+)pt\]\s*axis cs:([^,]+),\s*)[\d.]+(\)\s*(?:--|;|\{\}))'
        text=re.sub(pattern,lambda m:m[1]+f"{val(m[3],shifts[int(m[2])],'utilization_pct')/scale:.9f}"+m[4],text)
        if number==7:
            text=re.sub(r'(\\node\[utillabel[^\]]*\] at \(\[[^\]]+\] axis cs:([^,]+),\s*)[\d.]+(\) \{)[\d.]+\\%\};',lambda m:m[1]+f"{val(m[2],'Aether','utilization_pct')/40:.9f}"+m[3]+f"{val(m[2],'Aether','utilization_pct'):.0f}"+r'\%};',text)
        else:
            method=methods[-1]
            def label(m):
                u=val(m[2],method,'utilization_pct')
                height=max(u/25,val(m[2],method,'speedup'),val(m[2],method,'ae'))
                return m[1]+f'{height:.9f}'+m[3]+f'{{{u:.1f}'+r'\%}'
            text=re.sub(r'(at \(\[xshift=-?\d+pt(?:, yshift=3pt)?\] axis cs:(\d+),\s*)[\d.]+(\) )\{[\d.]+\\%\}',label,text)
        fragment=out/f'figure{number}_data.tex';fragment.write_text(text)
        wrapper=(r'\documentclass[tikz,border=4pt]{standalone}'+'\n'+r'\renewcommand{\rmdefault}{ptm}'+'\n'+r'\usepackage{calc,pgfplots}'+'\n'+r'\usetikzlibrary{patterns,shapes.geometric}'+'\n'+r'\pgfplotsset{compat=1.18}'+'\n'+r'\begin{document}'+'\n'+r'\setlength{\textwidth}{43pc}'+'\n'+r'\setlength{\columnwidth}{21pc}'+'\n'+f'\\input{{{fragment.name}}}\n'+r'\end{document}'+'\n')
        tex=out/f'figure{number}.tex';tex.write_text(wrapper)
        with (out/f'figure{number}_build.log').open('w') as log:
            subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error',tex.name],cwd=out,stdout=log,stderr=subprocess.STDOUT,check=True)
        print(out/f'figure{number}.pdf',flush=True)


if __name__=='__main__':main()
