"""Check paper hardware metrics against archived implementation reports."""
import csv
from collections import Counter, defaultdict
from decimal import Decimal
import gzip
import json
from pathlib import Path
import re

from common import ROOT, write_csv


TILE_CATEGORIES = ['Template FUs', 'Ctrl. Memory', 'Register File', 'Crossbar', 'Other']


def tile_category(suffix):
    # Include each module's flattened state, including its completion flags.
    for prefixes, category in [(['element'], 'Template FUs'),
                               (['ctrl_mem'], 'Ctrl. Memory'),
                               (['register_cluster'], 'Register File'),
                               (['fu_crossbar', 'routing_crossbar'], 'Crossbar')]:
        if any(re.match(re.escape(prefix) + r'(?:/|_|$)', suffix) for prefix in prefixes):
            return category
    return 'Other'


def recount_tile_instances(def_path, cell_rows):
    cell_counts = {r['name']: int(r['instance_count']) for r in cell_rows}
    cell_areas = {r['name']: Decimal(r['area_um2']) / cell_counts[r['name']] for r in cell_rows}
    counts, group_counts = Counter(), Counter()
    areas = defaultdict(Decimal)
    declared = None
    complete = False
    with gzip.open(def_path, 'rt') as handle:
        active = False
        for line in handle:
            if line.startswith('COMPONENTS '):
                declared = int(line.split()[1])
                active = True
                continue
            if active and line.startswith('END COMPONENTS'):
                complete = True
                break
            if not active or not line.startswith('- '):
                continue
            _, instance, cell, *_ = line.split()
            if cell not in cell_areas:
                raise ValueError(f'Unpriced DEF cell type: {cell}')
            counts[cell] += 1
            match = re.match(r'^tile__(\d+)(?:/|_)(.*)', instance)
            group = (f'tile_{int(match[1])}', tile_category(match[2])) if match else ('non_tile', 'Controller')
            areas[group] += cell_areas[cell]
            group_counts[group] += 1
    if not complete or sum(counts.values()) != declared or counts != cell_counts:
        raise ValueError('DEF component counts differ from the archived cell-type report')
    return areas, group_counts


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

    power_path = 'hardware/revised/power_postRouteOpt.rpt'
    power_text = (root / power_path).read_text()
    report_power = float(re.search(r'^Total Power:\s+([\d.]+)', power_text, re.M)[1])
    if not re.search(r'Power Units\s*=\s*1mW', power_text):
        raise ValueError('Unexpected power report units')
    compare('post_route_power_report_mw', report_power, power, 1e-6, power_path + ' + ' + details_path)
    compare('paper_power_mw', power, expected['section_vi_f']['power_mw'], .05, details_path)
    clock_period_us = float(re.search(r'Clock Period:\s*([\d.]+) usec', power_text)[1])
    compare('clock_mhz', 1 / clock_period_us, expected['section_vi_f']['clock_mhz'], 1e-8, power_path)

    instance_source = 'DEF COMPONENTS + innovus_area_by_cell_type.csv'
    areas, counts = recount_tile_instances(root / 'data/figure12/cgra.def.gz',
                                          rows(area_dir + 'innovus_area_by_cell_type.csv'))
    if {tile for tile, _ in areas} != {r['name'] for r in tile_rows}:
        raise ValueError('DEF tile groups differ from the archived tile report')
    for row in tile_rows:
        name = row['name']
        compare(name + '_instance_area_um2', float(sum(a for (tile, _), a in areas.items() if tile == name)),
                float(row['area_um2']), 1e-4, instance_source)
        compare(name + '_instance_count', sum(n for (tile, _), n in counts.items() if tile == name),
                int(row['instance_count']), 0, instance_source)
    breakdown = []
    for tile in tiles:
        name = tile['name']
        for category in TILE_CATEGORIES:
            value = float(areas[name, category])
            breakdown.append(dict(tile=name, component=category, instance_count=counts[name, category],
                                  area_um2=value, distribution_pct=100 * value / float(tile['area_um2'])))
    for row in table_rows:
        row['distribution_base'] = 'Total including cited SPM'
    category_shares = {}
    category_rows = []
    for category in TILE_CATEGORIES:
        value = float(sum(a for (tile, cat), a in areas.items() if tile != 'non_tile' and cat == category))
        percent = 100 * value / tile_area
        category_shares[category] = percent
        compare(category + '_tile_pct', percent, expected['tile_breakdown_pct'][category], .05, instance_source)
        category_rows.append(dict(component=category, area_um2=value, distribution_pct=percent,
                                  paper_area_um2='', paper_distribution_pct=expected['tile_breakdown_pct'][category],
                                  source=instance_source, distribution_base='Tile (x16)'))
    table_rows[1:1] = category_rows
    write_csv(output / 'table2.csv', table_rows)
    write_csv(output / 'tile_breakdown.csv', breakdown)

    result = dict(standard_cell_area_um2=cell_area, total_area_with_cited_spm_um2=total,
                  power_mw=power, clock_mhz=1 / clock_period_us,
                  tile_breakdown_pct=category_shares,
                  layout='data/figure12/layout.pdf',
                  coverage='Table II areas and shares including tile categories, Section VI-F power and clock',
                  excluded='Independent SPM characterization, RTL execution')
    (output / 'hardware.json').write_text(json.dumps(result, indent=2) + '\n')
    return result, checks
