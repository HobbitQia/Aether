"""Check paper hardware metrics against archived implementation reports."""
import csv
import json
from pathlib import Path
import re

from common import ROOT, write_csv


def validate(output, root=ROOT):
    output = Path(output)
    output.mkdir(parents=True, exist_ok=True)
    expected = json.loads((root / 'reference/hardware.json').read_text())
    checks = []

    def compare(metric, actual, reference, tolerance, source):
        if abs(actual - reference) > tolerance:
            raise ValueError(f'{metric}: {actual} differs from {reference} (tolerance {tolerance})')
        checks.append(dict(metric=metric, actual=actual, expected=reference,
                           tolerance=tolerance, source=source, matched=True))

    def rows(path):
        with (root / path).open() as handle:
            return list(csv.DictReader(handle, skipinitialspace=True))

    details_path = 'data/figure12/cgra_DETAILS.rpt'
    stages = {r['Physical Design Stage']: r for r in rows(details_path)}
    final = stages['postRouteOpt']
    cell_area = float(final['Standard Cell Area (um^2)'])
    power = float(final['Total Power (mW)'])
    area_dir = 'hardware/revised/area_breakdown/'
    tile_rows = rows(area_dir + 'innovus_area_by_tile.csv')
    tiles = [r for r in tile_rows if re.fullmatch(r'tile_\d+', r['name'])]
    if {r['name'] for r in tiles} != {f'tile_{i}' for i in range(16)} or len(tile_rows) != 17:
        raise ValueError('Expected 16 tiles and one non_tile row')
    tile_area = sum(float(r['area_um2']) for r in tiles)
    controller = float(next(r for r in tile_rows if r['name'] == 'non_tile')['area_um2'])
    compare('tiles_plus_non_tile_area_um2', tile_area + controller, cell_area, 1e-4,
            area_dir + 'innovus_area_by_tile.csv + ' + details_path)
    for filename in ['innovus_area_by_top_hierarchy.csv', 'innovus_area_by_cell_type.csv']:
        total = sum(float(r['area_um2']) for r in rows(area_dir + filename))
        compare(filename + '_sum_um2', total, cell_area, 1e-4, area_dir + filename)

    table = expected['table_ii']
    # SPM is a paper input from the cited SRAM study, not an instantiated macro.
    spm = table['spm_area_um2']
    total = tile_area + controller + spm
    table_rows = []
    for name, area, key in [('Tile (x16)', tile_area, 'tiles'),
                            ('Controller', controller, 'controller'), ('8KB SPM', spm, 'spm')]:
        percent = 100 * area / total
        if key != 'spm':
            compare(key + '_area_um2', area, table[key + '_area_um2'], .05,
                    area_dir + 'innovus_area_by_tile.csv')
        compare(key + '_pct', percent, table[key + '_pct'], .05,
                'report areas plus separately cited SPM area')
        table_rows.append(dict(component=name, area_um2=area, distribution_pct=percent,
                               paper_area_um2=table[key + '_area_um2'],
                               paper_distribution_pct=table[key + '_pct'],
                               source='cited SPM input' if key == 'spm' else 'archived tile area report'))
    compare('total_area_um2', total, table['total_area_um2'], .05, 'tile + non_tile + cited SPM')
    table_rows.append(dict(component='Total', area_um2=total, distribution_pct=100,
                           paper_area_um2=table['total_area_um2'], paper_distribution_pct=100,
                           source='sum of components'))
    write_csv(output / 'table2.csv', table_rows)

    power_path = 'hardware/revised/power_postRouteOpt.rpt'
    power_text = (root / power_path).read_text()
    report_power = float(re.search(r'^Total Power:\s+([\d.]+)', power_text, re.M)[1])
    if not re.search(r'Power Units\s*=\s*1mW', power_text):
        raise ValueError('Unexpected power report units')
    compare('post_route_power_report_mw', report_power, power, 1e-6, power_path + ' + ' + details_path)
    compare('paper_power_mw', power, expected['section_vi_f']['power_mw'], .05, details_path)
    clock_period_us = float(re.search(r'Clock Period:\s*([\d.]+) usec', power_text)[1])
    compare('clock_mhz', 1 / clock_period_us, expected['section_vi_f']['clock_mhz'], 1e-8, power_path)

    result = dict(standard_cell_area_um2=cell_area, total_area_with_cited_spm_um2=total,
                  power_mw=power, clock_mhz=1 / clock_period_us,
                  layout='data/figure12/layout.pdf',
                  coverage='Table II top-level areas and shares, Section VI-F power and clock',
                  excluded='Tile-internal category percentages, independent SPM characterization, RTL execution')
    (output / 'hardware.json').write_text(json.dumps(result, indent=2) + '\n')
    return result, checks
