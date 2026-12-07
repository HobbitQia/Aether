import shutil
import gzip
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from check_hardware import validate, recount_tile_instances


class HardwareChecks(unittest.TestCase):
    def test_archived_reports_match_paper(self):
        with tempfile.TemporaryDirectory() as temporary:
            result, checks = validate(Path(temporary))
            self.assertAlmostEqual(result['standard_cell_area_um2'], 87427.0308596)
            self.assertAlmostEqual(result['power_mw'], 344.84481996)
            self.assertEqual({k: round(v, 1) for k, v in result['tile_breakdown_pct'].items()},
                             {'Template FUs': 10.3, 'Ctrl. Memory': 54.2,
                              'Register File': 10.1, 'Crossbar': 21.0, 'Other': 4.5})
            self.assertTrue(all(row['matched'] for row in checks))
            self.assertTrue((Path(temporary) / 'table2.csv').is_file())
            self.assertTrue((Path(temporary) / 'tile_breakdown.csv').is_file())

    def test_tile_instance_classification_and_inventory(self):
        instances = ['tile__0_element/U1', 'tile__0_element_done_reg_0_',
                     'tile__0_ctrl_mem/reg_file/U2', 'tile__0_register_cluster_reg_bank__0_U3',
                     'tile__0_fu_crossbar_done_reg_0_', 'tile__0_const_mem_U4', 'controller/U5']
        report = [{'name': 'CELL', 'instance_count': '7', 'area_um2': '14.0'}]
        with tempfile.TemporaryDirectory() as temporary:
            path = Path(temporary) / 'test.def.gz'
            with gzip.open(path, 'wt') as handle:
                handle.write('COMPONENTS 7 ;\n')
                for name in instances:
                    handle.write(f'- {name} CELL ;\n')
                handle.write('END COMPONENTS\n')
            areas, counts = recount_tile_instances(path, report)
            self.assertEqual(areas['tile_0', 'Template FUs'], 4)
            self.assertEqual(counts['tile_0', 'Template FUs'], 2)
            self.assertEqual(areas['tile_0', 'Ctrl. Memory'], 2)
            self.assertEqual(areas['tile_0', 'Register File'], 2)
            self.assertEqual(areas['tile_0', 'Crossbar'], 2)
            self.assertEqual(areas['tile_0', 'Other'], 2)
            self.assertEqual(areas['non_tile', 'Controller'], 2)
            report[0]['instance_count'] = '8'
            with self.assertRaisesRegex(ValueError, 'component counts differ'):
                recount_tile_instances(path, report)

    def test_inconsistent_reports_fail(self):
        cases = [
            ('hardware/revised/area_breakdown/innovus_area_by_tile.csv', '37134.414359', '38134.414359'),
            ('hardware/revised/power_postRouteOpt.rpt', '344.84481996', '346.84481996'),
        ]
        for filename, old, new in cases:
            with self.subTest(filename=filename), tempfile.TemporaryDirectory() as temporary:
                root = Path(temporary)
                for directory in ['reference', 'data/figure12', 'hardware/revised']:
                    (root / directory).mkdir(parents=True, exist_ok=True)
                shutil.copy2(ROOT / 'reference/hardware.json', root / 'reference/hardware.json')
                shutil.copy2(ROOT / 'data/figure12/cgra_DETAILS.rpt', root / 'data/figure12/cgra_DETAILS.rpt')
                shutil.copytree(ROOT / 'hardware/revised/area_breakdown', root / 'hardware/revised/area_breakdown')
                shutil.copy2(ROOT / 'hardware/revised/power_postRouteOpt.rpt', root / 'hardware/revised/power_postRouteOpt.rpt')
                report = root / filename
                self.assertIn(old, report.read_text())
                report.write_text(report.read_text().replace(old, new))
                with self.assertRaises(ValueError):
                    validate(root / 'output', root=root)


if __name__ == '__main__':
    unittest.main()
