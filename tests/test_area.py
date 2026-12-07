"""Regression checks for vector FU estimates and normalization."""
import copy
import json
from pathlib import Path
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from common import area, fu_cost, vector_area


class AreaTests(unittest.TestCase):
    def test_vector_design_and_baseline_include_same_resources(self):
        extension = 16 * (4 * 14497 + 3 * 6845)
        for kernel in ['fir', 'conv']:
            baseline = ROOT / f'data/figure7/{kernel}/baseline/mapped.mlir'
            self.assertEqual(vector_area(baseline), extension)
            for method, scalar_area in [('Aether', 2553152), ('APEX', 2506144)]:
                d = ROOT / f'data/figure7/{kernel}/{method}'
                self.assertEqual(area(d / 'hardware.json', d / 'mapped.mlir'), scalar_area + extension)
        scalar = ROOT / 'data/figure7/gemm/Aether/mapped.mlir'
        self.assertEqual(vector_area(scalar), 0)

    def test_costs_match_the_compiler_estimates(self):
        spec = json.loads((ROOT / 'config/area_model.json').read_text())['operations']
        self.assertEqual(fu_cost('vmul4'), spec['neura.vmul'])
        self.assertEqual(fu_cost('reduce_add4'), spec['neura.vector.reduce.add'])

    def test_additional_vector_unit_is_not_free(self):
        d = ROOT / 'data/figure7/fir/Aether'
        hw = json.loads((d / 'hardware.json').read_text())
        template = next(t for t in hw['hardware_configuration']['hardware_templates']
                        if any(f['op_type'] == 'neura.vmul' for f in t['functional_units']))
        unit = next(f for f in template['functional_units'] if f['op_type'] == 'neura.vmul')
        template['functional_units'].append(copy.deepcopy(unit))
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / 'hardware.json'
            path.write_text(json.dumps(hw))
            self.assertEqual(area(path, d / 'mapped.mlir') - area(d / 'hardware.json', d / 'mapped.mlir'), 16 * 57988)

    def test_unknown_cost_and_unsupported_width_fail(self):
        with self.assertRaisesRegex(ValueError, 'Unpriced FU'):
            fu_cost('unknown_fu')
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / 'mapped.mlir'
            path.write_text('%0 = "neura.vmul"(%a, %b) : (vector<8xi32>, vector<8xi32>) -> vector<8xi32>\n')
            with self.assertRaisesRegex(ValueError, 'Unsupported vector FU type'):
                vector_area(path)


if __name__ == '__main__':
    unittest.main()
