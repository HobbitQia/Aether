#!/usr/bin/env python3
"""Run the documented AE workflow and export container execution metadata."""
import argparse
from uuid import uuid4
import json
import os
from pathlib import Path
import platform
import re
import shutil
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', nargs='?', choices=['check','figures','reproduce'], default='reproduce')
    args = parser.parse_args()
    if platform.machine() not in ['x86_64','AMD64']:
        parser.error('Use the linux/amd64 image for the supplied executables.')
    tag = os.environ.get('RUN_TAG') or f'run-{uuid4().hex[:12]}'
    if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_.-]*', tag):
        parser.error('RUN_TAG must be a directory name containing letters, numbers, dots, underscores or hyphens.')
    try:
        jobs = int(os.environ.get('JOBS','4'))
        if jobs < 1:
            raise ValueError()
    except ValueError:
        parser.error('JOBS must be a positive integer.')
    try:
        timeout = int(os.environ.get('TIMEOUT','240'))
        if timeout < 1:
            raise ValueError()
    except ValueError:
        parser.error('TIMEOUT must be a positive integer in seconds.')
    results = ROOT/'results'
    try:
        results.mkdir(exist_ok=True)
        probe = results/f'.write-test-{os.getpid()}'
        probe.write_text('');probe.unlink()
    except OSError as error:
        parser.error(f'Results directory is not writable: {results}. Mount a directory owned by the container UID. {error}')
    run = results/tag
    if run.exists():
        parser.error(f'{run} already exists. Set RUN_TAG to a new name.')
    run.mkdir()
    metadata = dict(action=args.action,run_tag=tag,jobs=jobs,timeout_seconds=timeout,
        python=platform.python_version(),machine=platform.machine(),
        status='running',commands=[])
    packages=ROOT/'container-packages.tsv'
    if packages.exists():
        shutil.copy2(packages,run/'container-packages.tsv')
    path=run/'container_run.json'
    def save():
        path.write_text(json.dumps(metadata,indent=2)+'\n')
    def execute(argv,label):
        record=dict(argv=argv,log=f'{label}.log')
        metadata['commands'].append(record);save();start=time.monotonic()
        with (run/f'{label}.log').open('w') as log:
            process=subprocess.Popen(argv,cwd=ROOT,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            for line in process.stdout:
                print(line,end='',flush=True);log.write(line);log.flush()
            code=process.wait()
        record.update(exit_code=code,seconds=time.monotonic()-start);save()
        if code:
            raise subprocess.CalledProcessError(code,argv)
    save()
    try:
        if args.action == 'reproduce':
            execute(['make','check'],'check')
            execute(['make','reproduce',f'RUN=results/{tag}',f'JOBS={jobs}',f'TIMEOUT={timeout}'],'reproduce')
            # All four deliverable PDFs are collected together for reviewers.
            shutil.copy2(results/'figures/figure12.pdf',run/'figures/figure12.pdf')
        else:
            execute(['make',args.action],args.action)
        metadata['status']='passed'
    except subprocess.CalledProcessError as error:
        metadata.update(status='failed',exit_code=error.returncode)
        raise SystemExit(error.returncode)
    except Exception as error:
        metadata.update(status='failed',error=str(error))
        raise
    finally:
        save()
    print(f'Completed. Results: {run}',flush=True)


if __name__ == '__main__':
    main()
