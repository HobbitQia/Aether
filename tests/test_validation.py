"""Validation must reject invalid inputs under Python optimization too."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class ValidationTests(unittest.TestCase):
    def invoke(self, script, *args):
        env = dict(os.environ, PYTHONOPTIMIZE='1')
        return subprocess.run([sys.executable, '-O', str(ROOT / 'scripts' / script),
                               *map(str, args)], env=env, text=True, capture_output=True)

    def test_invalid_binding_rejected_with_optimization(self):
        case = ROOT / 'data/figure7/relu/Aether'
        with tempfile.TemporaryDirectory() as temporary:
            mapping = Path(temporary) / 'mapped.mlir'
            text, count = re.subn(r'template_id = \d+', 'template_id = 99999',
                                 (case / 'mapped.mlir').read_text(), count=1)
            self.assertEqual(count, 1)
            mapping.write_text(text)
            process = self.invoke('check_schedule.py', mapping, case / 'hardware.json')
            self.assertNotEqual(process.returncode, 0)
            self.assertIn('99999', process.stderr)

    def test_semantic_error_rejected_with_optimization(self):
        with tempfile.TemporaryDirectory() as temporary:
            data = Path(temporary) / 'figure9'
            shutil.copytree(ROOT / 'data/figure9/harris', data / 'harris')
            fused = data / 'harris/fusion_on.mlir'
            text = fused.read_text()
            self.assertIn('arith.muli', text)
            fused.write_text(text.replace('arith.muli', 'arith.addi', 1))
            process = self.invoke('check_applications.py', data)
            self.assertNotEqual(process.returncode, 0)
            self.assertIn("ValueError: ('harris', 0)", process.stderr)
            self.assertFalse((Path(temporary) / 'application_checks.json').exists())


if __name__ == '__main__':
    unittest.main()
