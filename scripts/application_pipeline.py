#!/usr/bin/env python3
"""Run the application fusion stages for Figures 8 and 9.

All variants use the same compiler, uniform UF search, per-app mining
parameters, archived latency model and archived UF1 homogeneous baseline.
No published speed or utilization value is an input to configuration selection.
"""

import argparse
import ast
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
import hashlib
import json
from pathlib import Path
import re
import statistics
import subprocess
import sys
import time

from common import write_csv
from primitives import account
from metrics import parse, read


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    root = Path(__file__).resolve().parents[1]
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--output", type=Path, required=True)
    p.add_argument("--opt", type=Path, default=root / "bin/application-opt")
    p.add_argument("--apps", nargs="+", default=["harris", "resnet", "lstm", "llama"],
                   choices=["harris", "resnet", "lstm", "llama"])
    p.add_argument("--ufs", nargs="+", type=int, default=[1, 2, 4, 8])
    p.add_argument("--uf-vector", nargs="+", type=int,
                   help="Per-source-loop UFs for one application, shared by every stage")
    p.add_argument("--jobs", type=int, default=4)
    p.add_argument("--timeout", type=int, default=120)
    p.add_argument("--selection", type=Path, default=root / "data/selection.json")
    p.add_argument("--area-cost-spec", type=Path)
    p.add_argument("--template-cost-spec", type=Path)
    p.add_argument("--schedule-outputs", action="store_true")
    p.add_argument("--fusion-execution-model", choices=["legacy", "serial"], default="legacy",
                   help="Unfused sibling execution model used by the fusion profitability check")
    p.add_argument("--fusion-semantic-guards", action="store_true")
    p.add_argument("--fusion-max-res-mii", type=int, default=0)
    p.add_argument("--fusion-max-fanout", type=int, default=0)
    p.add_argument("--backtrack-config", default="customized",
                   help="Existing mapper search budget; default keeps the archived 5-location/3-depth setting")
    p.add_argument("--stages", nargs="+", choices=["DFG", "+FU", "Full_on"],
                   default=["DFG", "+FU", "Full_on"])
    args = p.parse_args()
    if min(args.fusion_max_res_mii, args.fusion_max_fanout) < 0:
        p.error("Fusion pressure limits must be nonnegative")
    if args.uf_vector:
        if len(args.apps) != 1 or min(args.uf_vector) < 1:
            p.error("A UF vector requires one application and positive factors")
        args.ufs = [1]  # One declared vector, not a uniform-UF sweep.
    output, binary = args.output.resolve(), args.opt.resolve()
    if output.exists() or not binary.is_file() or min(args.ufs + [args.jobs, args.timeout]) < 1:
        p.error("Use a new output directory, an existing compiler and positive run parameters")
    output.mkdir(parents=True)
    architecture = root / "config/application_architecture.yaml"
    selection_path = args.selection.resolve()
    selection = json.loads(selection_path.read_text())["figure8_candidates"]
    area_source = root / "data/area_model/fu_model.py"
    constants = {}
    for node in ast.parse(area_source.read_text()).body:
        if isinstance(node, ast.Assign):
            for target in node.targets:
                if isinstance(target, ast.Name) and target.id in {
                    "AREA_SPEC", "TILE_FUS", "ARCH_FU_AREA", "ARCH_FU_COMPOUND", "NEURA_OP_TO_BASELINE_FU"}:
                    constants[target.id] = ast.literal_eval(node.value)

    def cost(fu):
        if fu in constants["ARCH_FU_COMPOUND"]:
            return sum(constants["AREA_SPEC"][op] for op in constants["ARCH_FU_COMPOUND"][fu])
        return constants["AREA_SPEC"].get(constants["ARCH_FU_AREA"].get(fu), 0)

    base_counts = Counter(constants["TILE_FUS"])
    base_area = 16 * sum(cost(fu) for fu in constants["TILE_FUS"])
    assert base_area == 2450528

    def area(path):
        templates = json.loads(path.read_text())["hardware_configuration"]["hardware_templates"]
        extra, unpriced = 0, set()
        for t in templates:
            ops = [fu["op_type"].split(".")[-1] for fu in t["functional_units"]]
            counts = Counter(constants["NEURA_OP_TO_BASELINE_FU"].get(op, op) for op in ops)
            for fu, n in counts.items():
                extra += max(0, n - base_counts[fu]) * cost(fu)
                if fu not in constants["ARCH_FU_AREA"] and fu not in constants["ARCH_FU_COMPOUND"]:
                    unpriced.add(fu)
        return base_area + 16 * extra, templates, sorted(unpriced)

    files = [architecture, selection_path, area_source, Path(__file__),
             root / "scripts/legacy_latency.py", root / "scripts/primitives.py",
             root / "scripts/metrics.py"]
    for app in args.apps:
        files += [root / f"data/figure8/{app}/single_func.mlir",
                  root / f"data/figure8/{app}/baseline/kernel_mapped.mlir"]
    files += [p.resolve() for p in [args.area_cost_spec, args.template_cost_spec] if p]
    if args.schedule_outputs:
        files.append(root / "scripts/schedule_template_outputs.py")
    manifest = dict(status="running", compiler=str(binary), compiler_sha256=sha(binary),
        inputs={str(f): sha(f) for f in files}, apps=args.apps, ufs=args.ufs,
        jobs=args.jobs, timeout_seconds=args.timeout, latency_model="archived-delay",
        mining={a: {k: selection[a][k] for k in ["min_support", "max_iter"]} for a in args.apps},
        source="Figure8 single_func affine source for every variant",
        stages={"DFG": "kernel fusion off, dedicated template per pattern, inclusive mapping",
                "+FU": "same DFG and latency as DFG, incremental-cost FU consolidation, inclusive mapping",
                "Full_on": "kernel fusion enabled, DFG mining and FU consolidation, inclusive mapping"},
        normalization="Archived Figure8 UF1 homogeneous cycles, held fixed across all stages and UFs",
        primary_selection="Minimum cycles, then minimum area, then minimum UF; failures retained",
        full_optional_selection="Choose among +FU and Full_on: report whether kernel fusion is actually selected",
        area_model="Same all-template historical FU model as current Figure8; excludes full-chip overheads",
        paper_modified=False)
    (output / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    manifest["stages"] = {k: v for k, v in manifest["stages"].items() if k in args.stages}
    manifest["selection_file"] = str(selection_path)
    manifest["area_filter_enabled"] = bool(args.area_cost_spec)
    manifest["template_cost_spec_enabled"] = bool(args.template_cost_spec)
    manifest["schedule_outputs"] = args.schedule_outputs
    manifest["fusion_execution_model"] = args.fusion_execution_model
    manifest["fusion_semantic_guards"] = args.fusion_semantic_guards
    manifest["uf_vector"] = args.uf_vector
    manifest["fusion_max_res_mii"] = args.fusion_max_res_mii
    manifest["fusion_max_fanout"] = args.fusion_max_fanout
    manifest["backtrack_config"] = args.backtrack_config
    (output / "runner_snapshot.py").write_bytes(Path(__file__).read_bytes())

    def run_point(app, uf):
        if args.uf_vector:
            uf = "_".join(map(str, args.uf_vector))
        point = output / app / f"uf{uf}"
        point.mkdir(parents=True)
        baseline = read(root / f"data/figure8/{app}/baseline/kernel_mapped.mlir")["cycles"]
        commands, rows = [], []

        def execute(argv, folder, stage):
            folder.mkdir(parents=True, exist_ok=True)
            log = folder / (stage + ".log")
            command = dict(argv=list(map(str, argv)), cwd=str(folder), log=str(log), status="running")
            commands.append(command)
            start = time.monotonic()
            try:
                with log.open("w") as stream:
                    result = subprocess.run(command["argv"], cwd=folder, stdout=stream,
                                            stderr=subprocess.STDOUT, timeout=args.timeout)
                command.update(exit_code=result.returncode, status="ok" if result.returncode == 0 else "failed")
                if result.returncode:
                    raise RuntimeError(f"{stage}: exit {result.returncode}; {log}")
            except subprocess.TimeoutExpired:
                command["status"] = "timeout"
                raise RuntimeError(f"{stage}: timeout; {log}")
            finally:
                command["seconds"] = time.monotonic() - start
                (point / "commands.json").write_text(json.dumps(commands, indent=2) + "\n")

        def opt(source, dest, flags, stage):
            # Match run_selected: the Taskflow frontend uses the built-in
            # counter-capable architecture; the mapping YAML describes the
            # lowered CGRA and does not advertise frontend counter support.
            arch_flags = [f"--architecture-spec={architecture}"] if stage in {"lower_ops", "map"} else []
            execute([binary, source, *arch_flags, *flags,
                     "--verify-each=true", "-o", dest], dest.parent, stage)

        def prepare(fusion):
            folder = point / ("fusion_on" if fusion else "fusion_off")
            source = root / f"data/figure8/{app}/single_func.mlir"
            if args.uf_vector:
                flags = ["--unroll-application=factors=" + ",".join(map(str, args.uf_vector))]
            else:
                flags = [f"--affine-loop-unroll=unroll-factor={uf}"] if uf > 1 else []
            flags += ["--affine-loop-tree-serialization", "--convert-affine-to-taskflow", "--construct-hyperblock-from-task"]
            if fusion:
                fusion_options = []
                if args.fusion_execution_model != "legacy":
                    fusion_options.append(f"sibling-execution={args.fusion_execution_model}")
                if args.fusion_semantic_guards:
                    fusion_options.append("semantic-guards=true")
                if args.fusion_max_res_mii:
                    fusion_options.append(f"max-fused-res-mii={args.fusion_max_res_mii}")
                if args.fusion_max_fanout:
                    fusion_options.append(f"max-fused-fanout={args.fusion_max_fanout}")
                flags.append("--fuse-task" + ("=" + " ".join(fusion_options) if fusion_options else ""))
            opt(source, folder / "task.mlir", flags + ["--classify-counters", "--convert-taskflow-to-neura"], "lower_taskflow")
            opt(folder / "task.mlir", folder / "before.mlir", ["--lower-affine", "--convert-scf-to-cf", "--convert-cf-to-llvm",
                "--assign-accelerator", "--lower-memref-to-neura", "--lower-arith-to-neura", "--lower-builtin-to-neura",
                "--lower-llvm-to-neura", "--promote-input-arg-to-const", "--fold-constant", "--canonicalize-return",
                "--canonicalize-live-in", "--leverage-predicated-value", "--transform-ctrl-to-data-flow", "--fold-constant"], "lower_ops")
            cfg = selection[app]
            mining = f"--iter-merge-pattern=min-support={cfg['min_support']} max-iter={cfg['max_iter']}"
            if args.area_cost_spec:
                mining += f" area-cost-spec={args.area_cost_spec.resolve()}"
            opt(folder / "before.mlir", folder / "mined.mlir",
                [mining], "mine")
            # Final IDs from separate mining rounds can collide; normalization
            # prevents hardware extraction from silently dropping used patterns.
            opt(folder / "mined.mlir", folder / "fused.mlir", ["--normalize-hardware-catalog"], "catalog")
            for name in ["before", "fused"]:
                execute([binary, folder / (name + ".mlir"), f"--audit-dfg=output={folder / (name + '.tsv')}",
                         "--verify-each=true", "-o", "/dev/null"], folder, "audit_" + name)
            if (folder / "before.tsv").read_bytes() != (folder / "fused.tsv").read_bytes():
                raise ValueError("DFG fusion changed the primitive SSA fingerprint")
            execute([sys.executable, root / "scripts/legacy_latency.py", folder / "fused.mlir",
                     "-o", folder / "latency.yaml"], folder, "latency_model")
            return folder

        for fusion, modes in [(False, [("DFG", "dedicated"), ("+FU", "aether")]),
                              (True, [("Full_on", "aether")])]:
            modes = [(stage, policy) for stage, policy in modes if stage in args.stages]
            if not modes:
                continue
            try:
                prepared = prepare(fusion)
            except (RuntimeError, ValueError) as error:
                rows += [dict(app=app, uf=uf, stage=stage, status="failed", failure=str(error)) for stage, _ in modes]
                continue
            for stage, policy in modes:
                folder = point / stage.replace("+", "plus_")
                row = dict(app=app, uf=uf, stage=stage, status="failed", fusion_enabled=fusion)
                try:
                    hw = folder / "hardware.json"
                    hw_flag = f"--hardware-merge=consolidation={policy} output={hw}"
                    if args.template_cost_spec:
                        hw_flag += f" cost-spec={args.template_cost_spec.resolve()}"
                    opt(prepared / "fused.mlir", folder / "hardware.mlir",
                        [hw_flag], "hardware")
                    estimated_area, templates, unpriced = area(hw)
                    if unpriced:
                        raise ValueError(f"Unpriced FU types: {unpriced}")
                    used = set(re.findall(r'pattern_name\s*=\s*"([^"]+)"', (prepared / "fused.mlir").read_text()))
                    supported = {p["name"] for t in templates for p in t["supported_composite_ops"]}
                    if used != supported:
                        raise ValueError(f"Hardware pattern coverage differs: {sorted(used ^ supported)}")
                    if policy == "dedicated" and any(len(t["supported_composite_ops"]) > 1 for t in templates):
                        raise ValueError("Dedicated template unexpectedly shares patterns")
                    opt(folder / "hardware.mlir", folder / "latency.mlir",
                        ["--init-exec-latency", f"--latency-spec={prepared / 'latency.yaml'}"], "assign_latency")
                    timing_input = folder / "latency.mlir"
                    if args.schedule_outputs:
                        timing_input = folder / "output_timing.mlir"
                        execute([sys.executable, root / "scripts/schedule_template_outputs.py",
                                 folder / "latency.mlir", "-o", timing_input, "--hardware", hw], folder, "output_timing")
                    opt(timing_input, folder / "data_mov.mlir", ["--insert-data-mov"], "data_mov")
                    mapped = folder / "mapped.mlir"
                    opt(folder / "data_mov.mlir", mapped,
                        [f"--map-to-accelerator=mapping-strategy=heuristic backtrack-config={args.backtrack_config} tile-sharing-mode=inclusive hardware-config={hw}"], "map")
                    records = parse(mapped.read_text())
                    expected = len(re.findall(r"^\s*neura\.kernel\b", (prepared / "fused.mlir").read_text(), re.M))
                    if len(records) != expected:
                        raise ValueError("Partial application mapping")
                    values, _ = account(mapped.read_text())
                    cycles = sum(r["latency"] for r in records)
                    row.update(status="mapped", cycles=cycles, baseline_cycles=baseline,
                        speedup=baseline / cycles, ae=baseline / cycles * base_area / estimated_area,
                        area=estimated_area, templates=len(templates), patterns=len(used), kernels=len(records),
                        utilization_pct=min(100, 100 * values["primitive_density"]),
                        raw_utilization_pct=100 * values["primitive_density"],
                        mapping=str(mapped), mapping_sha256=sha(mapped), hardware_sha256=sha(hw),
                        input_sha256=sha(prepared / "before.mlir"), fused_sha256=sha(prepared / "fused.mlir"),
                        latency_sha256=sha(prepared / "latency.yaml"), primitive_audit="pass", coverage_audit="pass")
                except (RuntimeError, ValueError) as error:
                    row["failure"] = str(error)
                folder.mkdir(exist_ok=True)
                (folder / "result.json").write_text(json.dumps(row, indent=2) + "\n")
                rows.append(row)
        (point / "results.json").write_text(json.dumps(rows, indent=2) + "\n")
        return rows

    results = []
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures = {pool.submit(run_point, app, uf): (app, uf) for app in args.apps for uf in args.ufs}
        for future in as_completed(futures):
            app, uf = futures[future]
            rows = future.result()
            results.extend(rows)
            write_csv(output / "all_results.csv", sorted(results, key=lambda r: (r["app"], r["uf"], r["stage"])))
            print(app, uf, [(r["stage"], round(r["speedup"], 3) if r["status"] == "mapped" else r.get("failure")) for r in rows], flush=True)
    selected = []
    for app in args.apps:
        for stage, pool_stages in [("DFG", ["DFG"]), ("+FU", ["+FU"]),
                                   ("Full_on", ["Full_on"]), ("Full_optional", ["+FU", "Full_on"])]:
            valid = [r for r in results if r["app"] == app and r["stage"] in pool_stages and r["status"] == "mapped"]
            if valid:
                best = min(valid, key=lambda r: (r["cycles"], r["area"], r["uf"], r["fusion_enabled"]))
                selected.append(dict(best, selected_stage=stage))
    write_csv(output / "selected.csv", selected)
    summary = []
    for stage in ["DFG", "+FU", "Full_on", "Full_optional"]:
        group = [r for r in selected if r["selected_stage"] == stage]
        if group:
            summary.append(dict(stage=stage, apps=len(group), complete=len(group) == len(args.apps),
                                **{key: statistics.mean(r[key] for r in group) for key in ["speedup", "ae", "utilization_pct"]}))
    write_csv(output / "summary.csv", summary)
    manifest.update(status="completed_with_failures" if any(r["status"] != "mapped" for r in results) else "completed",
                    total_cases=len(results), mapped_cases=sum(r["status"] == "mapped" for r in results))
    (output / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(json.dumps(summary, indent=2), flush=True)


if __name__ == "__main__":
    main()
