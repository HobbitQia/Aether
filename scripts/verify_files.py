#!/usr/bin/env python3
"""Verify the distributed inputs and sources against their SHA256 manifest."""
import hashlib
import json
from pathlib import Path

root=Path(__file__).resolve().parents[1]
manifest=json.loads((root/'MANIFEST.json').read_text())
failed=[]
for name,expected in manifest['files'].items():
    path=root/name
    if not path.is_file() or hashlib.sha256(path.read_bytes()).hexdigest()!=expected:
        failed.append(name)
if failed:raise SystemExit('File checksum mismatch: '+', '.join(failed))
print(f"Verified {len(manifest['files'])} source/data files")
