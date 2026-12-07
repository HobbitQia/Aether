import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from check_hardware import validate


class HardwareChecks(unittest.TestCase):
    def test_archived_reports_match_paper(self):
        with tempfile.TemporaryDirectory() as temporary:
            result, checks = validate(Path(temporary))
            self.assertAlmostEqual(result['standard_cell_area_um2'], 87427.0308596)
            self.assertAlmostEqual(result['power_mw'], 344.84481996)
            self.assertTrue(all(row['matched'] for row in checks))
            self.assertTrue((Path(temporary) / 'table2.csv').is_file())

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
