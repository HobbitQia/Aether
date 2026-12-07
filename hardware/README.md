# Hardware

Figure 12, Table II and Section VI-F describe the same physical implementation. Hardware evaluation checks the reported area and power against archived implementation reports and exports the saved layout. Run `make figure12 RUN=results/run1` to produce `table2.csv`, `tile_breakdown.csv`, `hardware.json` and `checks.json` under `results/run1/layout/`, together with `results/run1/figures/figure12.pdf`.

| Path | Contents |
| --- | --- |
| `source/cgra.v`, `source/tile.v` | Earlier reference RTL with CGRA top module `Cgra4x4TemplateRTL` |
| `source/synthesize.tcl` | Reference Design Compiler synthesis and Innovus handoff script |
| `revised/synthesize.tcl`, `revised/cgra.sdc` | Original 800 MHz synthesis script and generated timing constraints |
| `revised/` | Revised netlist, synthesis reports and archived Innovus power reports |
| `revised/area_breakdown/` | Archived area summaries by tile, hierarchy and cell type |
| `../data/figure12/` | Saved layout, DEF and physical-design summary for Figure 12 |

The reference RTL and revised implementation are separate archived snapshots whose equivalence has not been established. The reference RTL blocks new template dispatch while a composite template is active. It therefore does not demonstrate the nonblocking execution across templates described in Section V-B. The available archives did not contain the template RTL generator or a complete Innovus flow. Automatic RTL generation and reproduction of the revised physical implementation are consequently outside this package's validation scope.

## Numerical checks

`scripts/check_hardware.py`, invoked by `make figure12` and `make check`, checks the following reported values. Expected paper values are stored in `reference/hardware.json`, and mismatches cause a nonzero exit code.

| Paper result | Check against archived evidence |
| --- | --- |
| Table II Tile area, 50,292.6 µm² | Sum the 16 tile rows in `innovus_area_by_tile.csv` |
| Table II Controller area, 37,134.4 µm² | Read the `non_tile` aggregate used for the paper's Controller row |
| Standard-cell area, 87,427.0 µm² | Cross-check tile, hierarchy and cell-type sums against the postRouteOpt summary |
| Table II total, 89,694.0 µm², and top-level shares | Add the cited SPM area of 2,267.0 µm² and recompute the total and percentages |
| Table II tile categories, 10.3%, 54.2%, 10.1%, 21.0% and 4.5% | Classify DEF cell instances and sum their areas for FUs, control memory, register files, crossbars and other logic |
| Section VI-F power, 344.8 mW, at 800 MHz | Compare the detailed postRouteOpt power report with the physical-design summary and read the clock period |

Area, power and percentage comparisons allow half a unit in the paper's last reported decimal place. Cross-checks between archived reports use their available numerical precision. The SPM value is an input from the cited SRAM study.

Tile categories are reconstructed from the DEF `COMPONENTS` records, using each cell type's reported area divided by its instance count in `innovus_area_by_cell_type.csv`. Instance names under `tile__N` are assigned by the prefixes below, including flattened instances and completion-state registers such as `element_done` and `fu_crossbar_done`.

| Category | Instance prefix within each tile |
| --- | --- |
| Template FUs | `element` |
| Ctrl. Memory | `ctrl_mem` |
| Register File | `register_cluster` |
| Crossbar | `fu_crossbar` or `routing_crossbar` |
| Other | Remaining tile instances, including constant memory and input queues |

The script checks the complete cell-type inventory against the archived report and checks each tile's instance count and total area against `innovus_area_by_tile.csv`. Table II category percentages use the combined area of all 16 tiles as the denominator. `tile_breakdown.csv` also records each tile separately. DEF coordinates and boundary geometry are not used.

Figure 12 is exported from the archived layout PDF, and the workflow does not rerun synthesis or place-and-route.

The power checks cover Aether. The APEX, DSAGEN and Plaid power comparisons in Section VI-F are outside this workflow because their implementation reports are not included.

## Report correspondence

The table below reports areas in µm² and power in mW. Innovus stage values are recorded in [`cgra_DETAILS.rpt`](../data/figure12/cgra_DETAILS.rpt), with links to the corresponding power reports in the table.

| Stage or boundary | Area | Power | Evidence |
| --- | ---: | ---: | --- |
| DC synthesis, standard cells | 84,008.65 | 146.29 | [`cgra_area.rpt`](revised/cgra_area.rpt), [`cgra_power.rpt`](revised/cgra_power.rpt), total row |
| Innovus postSynth, standard cells | 84,008.65 | 289.05 | `cgra_DETAILS.rpt`, [`power_postSynth.rpt`](revised/power_postSynth.rpt) |
| Innovus postRoute, standard cells | 88,036.62 | 347.00 | `cgra_DETAILS.rpt`, [`power_postRoute.rpt`](revised/power_postRoute.rpt) |
| Innovus postRouteOpt, standard cells | 87,427.03 | 344.84 | `cgra_DETAILS.rpt`, [`power_postRouteOpt.rpt`](revised/power_postRouteOpt.rpt) |
| Core floorplan | 300,038.79 | N/A | `cgra_DETAILS.rpt`, DEF core bounds |
| Die floorplan | 306,701.05 | N/A | [`cgra.def.gz`](../data/figure12/cgra.def.gz), `DIEAREA` |

Table II uses the postRouteOpt standard-cell area, comprising 50,292.6 for the tiles and 37,134.4 for the controller, totaling 87,427.0. Adding the separately cited 8 KB SPM area of 2,267.0 gives a total of 89,694.0. This SPM is not an instantiated SRAM macro in the archived reports. Core and die areas include placement space and differ from the summed cell area. The die also includes the margin surrounding the core boundary.

The DC power report uses TT libraries at 0.7 V, while Innovus uses the `WC_VIEW` analysis view at 0.77 V. The Innovus postSynth report lists FF libraries, and the postRoute and postRouteOpt reports specify primary-input and sequential activity of 0.20. No activity file is provided for those power analyses, and their values are not interchangeable with the DC total. The paper uses the postRouteOpt total, rounded to 344.8 mW.

Hostnames and local library-directory prefixes have been redacted from reports and the DEF header. The revised synthesis script uses placeholders for local directories while preserving the original synthesis settings. Numerical results, library filenames and layout geometry are also unchanged.

## Tools and settings

Versions are recorded in the archived synthesis reports and DEF header.

| Item | Version or setting |
| --- | --- |
| Synthesis | Synopsys Design Compiler L-2016.03-SP1 |
| Physical implementation | Cadence Innovus 20.10-p004_1 |
| Synthesis library | ASAP7 7 nm, RVT, TT at 0.7 V and 25°C |
| Innovus power analysis | `WC_VIEW` at 0.77 V, with FF libraries listed in the postSynth report |
| Optimization | `compile_ultra`, 4 threads |
| Timing constraints | Clock on `clk` and false path from `reset` |
| Clock period | Reference script uses 1000 ps (1 GHz). Revised script, SDC and reports use 1250 ps (800 MHz). |

The 1000 ps constraint belongs to the earlier reference synthesis script. Both [`revised/synthesize.tcl`](revised/synthesize.tcl) and [`revised/cgra.sdc`](revised/cgra.sdc) specify a 1250 ps clock, matching the 800 MHz reports and paper. These files are archived from the revised synthesis run, which the reference script does not recreate.

Replace `<WORK_DIR>` and `<OUTPUT_DIR>` in the revised script with local directories before running synthesis. The script expects libraries under `<WORK_DIR>/libs/` and its original RTL input at `<WORK_DIR>/rtl/cgra.v`.

The software configurations retain their 1 GHz setting, and `scripts/legacy_latency.py` quantizes template delays using 1000 ps. These recorded mapping settings differ from the 800 MHz physical implementation. The AE workflow does not establish physical timing closure for those schedules.

## Run synthesis

Configure a licensed Design Compiler installation with `dc_shell` on `PATH`. Set `ASAP7_LIB_DIR` to the directory containing the five `.db` files listed in `source/synthesize.tcl`, then run these commands from the repository root:

```sh
export ASAP7_LIB_DIR=/path/to/asap7/db
dc_shell -f hardware/source/synthesize.tcl
```

The script reads the adjacent `tile.v` and `cgra.v`, then writes netlists, SDC constraints and reports to `build/hardware/`. It exports files for Innovus without running place-and-route, and the complete Innovus flow is not included. Docker does not bundle the EDA tools or `.db` libraries, which are unnecessary for `make figure12` because it uses archived reports and the saved layout PDF.
