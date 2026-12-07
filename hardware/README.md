# Hardware

The AE workflow reproduces compiler optimization and mapping results for Figures 7–9 and checks the saved layout geometry for Figure 12. `scripts/check_schedule.py` independently checks template occupancy, mutual exclusion and port constraints in software schedules; these checks do not verify RTL execution.

| Path | Contents |
| --- | --- |
| `source/cgra.v`, `source/tile.v` | Earlier reference RTL; CGRA top module: `Cgra4x4TemplateRTL` |
| `source/synthesize.tcl` | Reference Design Compiler synthesis and Innovus handoff script |
| `revised/synthesize.tcl`, `revised/cgra.sdc` | Original 800 MHz synthesis script and generated timing constraints |
| `revised/` | Revised netlist, synthesis reports and archived Innovus power reports |
| `../data/figure12/` | Saved layout, DEF and physical-design summary for Figure 12 |

The reference RTL and revised implementation are separate archived snapshots; their equivalence has not been established. The reference RTL blocks new template dispatch while a composite template is active, so it does not demonstrate the cross-template nonblocking execution described in Section V-B. The available archives did not contain the template RTL generator or a complete Innovus flow; automatic RTL generation and reproduction of the revised physical implementation are outside this package's validation scope.

## Report correspondence

Areas below are in µm² and power is in mW. The Innovus stage values are recorded in [`cgra_DETAILS.rpt`](../data/figure12/cgra_DETAILS.rpt); the corresponding power reports are also included below.

| Stage or boundary | Area | Power | Evidence |
| --- | ---: | ---: | --- |
| DC synthesis, standard cells | 84,008.65 | 146.29 | [`cgra_area.rpt`](revised/cgra_area.rpt), [`cgra_power.rpt`](revised/cgra_power.rpt), total row |
| Innovus postSynth, standard cells | 84,008.65 | 289.05 | `cgra_DETAILS.rpt`, [`power_postSynth.rpt`](revised/power_postSynth.rpt) |
| Innovus postRoute, standard cells | 88,036.62 | 347.00 | `cgra_DETAILS.rpt`, [`power_postRoute.rpt`](revised/power_postRoute.rpt) |
| Innovus postRouteOpt, standard cells | 87,427.03 | 344.84 | `cgra_DETAILS.rpt`, [`power_postRouteOpt.rpt`](revised/power_postRouteOpt.rpt) |
| Core floorplan | 300,038.79 | — | `cgra_DETAILS.rpt`, DEF core bounds |
| Die floorplan | 306,701.05 | — | [`cgra.def.gz`](../data/figure12/cgra.def.gz), `DIEAREA` |

Table II uses the postRouteOpt standard-cell area: 50,292.6 for the tiles plus 37,134.4 for the controller gives 87,427.0. The separately cited 8 KB SPM area of 2,267.0 gives a total of 89,694.0; it is not an instantiated SRAM macro in these reports. Core and die areas include placement space, with a margin between the core boundary and die boundary, and therefore differ from the summed cell area.

The power reports use different analysis settings: DC uses TT libraries at 0.7 V, whereas Innovus reports use the `WC_VIEW` analysis view at 0.77 V, with FF libraries listed in `power_postSynth.rpt`. The postRoute and postRouteOpt reports specify primary-input and sequential activity of 0.20 without an activity file. Their values are not interchangeable with the DC total. The paper uses the postRouteOpt total, rounded to 344.8 mW.

Hostnames and local library-directory prefixes have been redacted from reports and the DEF header. Local directories in the revised synthesis script use placeholders. Numerical results, synthesis settings, library filenames and layout geometry are unchanged.

## Tools and settings

Versions are recorded in the archived synthesis reports and DEF header.

| Item | Version or setting |
| --- | --- |
| Synthesis | Synopsys Design Compiler L-2016.03-SP1 |
| Physical implementation | Cadence Innovus 20.10-p004_1 |
| Synthesis library | ASAP7 7 nm, RVT, TT; 0.7 V, 25°C |
| Innovus power analysis | `WC_VIEW`, 0.77 V; FF libraries listed in the postSynth report |
| Optimization | `compile_ultra`, 4 threads |
| Timing constraints | Clock on `clk`; false path from `reset` |
| Clock period | Reference script: 1000 ps (1 GHz); revised script, SDC and reports: 1250 ps (800 MHz) |

The 1000 ps constraint belongs to the earlier reference synthesis script. The archived [`revised/synthesize.tcl`](revised/synthesize.tcl) sets `clock_period_ps` to 1250, and [`revised/cgra.sdc`](revised/cgra.sdc) records a 1250 ps clock, matching the 800 MHz reports and paper. Both files are archived from the revised 800 MHz synthesis run. Replace `<WORK_DIR>` and `<OUTPUT_DIR>` in the revised script with local directories; the script expects libraries under `<WORK_DIR>/libs/` and its original RTL input at `<WORK_DIR>/rtl/cgra.v`. Running the reference script does not recreate the revised implementation. The software configurations also retain their 1 GHz setting, and `scripts/legacy_latency.py` quantizes template delays using 1000 ps. These are the mapping model's recorded settings, separate from the 800 MHz physical implementation; the AE does not establish physical timing closure for those schedules.

## Run synthesis

Configure a licensed Design Compiler installation with `dc_shell` on `PATH`. Set `ASAP7_LIB_DIR` to the directory containing the five `.db` files listed in `source/synthesize.tcl`. From the repository root:

```sh
export ASAP7_LIB_DIR=/path/to/asap7/db
dc_shell -f hardware/source/synthesize.tcl
```

The script reads the adjacent `tile.v` and `cgra.v`, then writes netlists, SDC constraints and reports to `build/hardware/`. It exports files for Innovus but does not run place-and-route; the complete Innovus flow is not included. The EDA tools and `.db` libraries are not bundled in Docker. `make figure12` uses the saved layout and DEF without these tools.
