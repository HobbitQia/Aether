# Hardware

| Path | Contents |
| --- | --- |
| `source/cgra.v`, `source/tile.v` | Archived CGRA and tile RTL; CGRA top module: `Cgra4x4TemplateRTL` |
| `source/synthesize.tcl` | Design Compiler synthesis and Innovus handoff script |
| `revised/` | Archived revised netlist and synthesis reports |
| `../data/figure12/` | Saved layout, DEF and physical-design summary for Figure 12 |

The RTL and revised implementation are separate archived snapshots; their equivalence has not been established. The supplied RTL blocks new template dispatch while a composite template is active. The template RTL generator is not included.

## Tools and settings

Versions are recorded in the archived synthesis reports and DEF header.

| Item | Version or setting |
| --- | --- |
| Synthesis | Synopsys Design Compiler L-2016.03-SP1 |
| Physical implementation | Cadence Innovus 20.10-p004_1 |
| Standard-cell library | ASAP7 7 nm, RVT, TT; 0.7 V, 25°C |
| Optimization | `compile_ultra`, 4 threads |
| Timing constraints | Clock on `clk`; false path from `reset` |
| Clock period | Supplied script: 1000 ps (1 GHz); revised reports: 1250 ps (800 MHz) |

## Run synthesis

Configure a licensed Design Compiler installation with `dc_shell` on `PATH`. Set `ASAP7_LIB_DIR` to the directory containing the five `.db` files listed in `source/synthesize.tcl`. From the repository root:

```sh
export ASAP7_LIB_DIR=/path/to/asap7/db
dc_shell -f hardware/source/synthesize.tcl
```

The script reads the adjacent `tile.v` and `cgra.v`, then writes netlists, SDC constraints and reports to `build/hardware/`. It exports files for Innovus but does not run place-and-route; the complete Innovus flow is not included. The EDA tools and `.db` libraries are not bundled in Docker. `make figure12` uses the saved layout and DEF without these tools.
