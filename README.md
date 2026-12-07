# Aether-HPCA'27-AE

This repo is for the HPCA 2027 paper **Aether: An Agile Framework for CGRA Customization via Coordinated Hierarchical Fusion**.

The artifact includes compiler sources, toolchains, workloads, saved mappings and plotting scripts for Figures 7, 8, 9 and 12. Figure 1 uses the LLaMA results from Figure 8, while Figure 12, Table II and Section VI-F describe the same physical implementation.

Figures 10 and 11 and comparisons with specialized third-party CGRAs are outside the scope of this package.

## Outline

- [Setup](#setup)
- [Reproduction](#reproduction)
- [Expected results](#expected-results)
- [Evaluation details](#evaluation-details)
- [Directory structure](#directory-structure)
- [License](#license)

## Setup

### 1. Requirements

- Git and Git LFS.
- Docker with daemon access, or Ubuntu 24.04 x86-64.
- Reproduction requires approximately 4 CPU cores and 8 GB RAM. Reserve at least 10 GB of disk space for the checkout, Docker image and one run. Building LLVM from source requires additional memory and disk space.

Native x86-64 is recommended because ARM hosts require `linux/amd64` emulation and may need a longer timeout. Network access is required during setup, while the experiments run offline.

### 2. Clone

Install Git LFS, then clone the repository:

```sh
git lfs install
git clone https://github.com/HobbitQia/Aether.git
cd Aether
git lfs pull
```

Do not skip `git lfs pull`: several bundled executables exceed 160 MB. Missing LFS downloads leave pointer files in place of binaries and cause Docker's executable version checks, such as `bin/kernel-opt --version`, to fail.

Choose either Docker or local setup and run all subsequent commands from the repository root.

### 3a. Docker

```sh
docker build --platform linux/amd64 -t aether-ae:latest .
mkdir -p docker-results
```

The Ubuntu 24.04 image includes the toolchains and plotting dependencies.

### 3b. Local installation

The bundled binaries require glibc ≥ 2.38 and GLIBCXX ≥ 3.4.30. The scripts require Python 3.10 or newer and use only the standard library. The local workflow was checked on Ubuntu 24.04.4 with Python 3.12.3.

```sh
sudo apt-get update
sudo apt-get install python3 make libstdc++6 zlib1g libffi8 libedit2 libtinfo6 \
  libxml2 texlive-latex-extra texlive-pictures texlive-fonts-recommended
```

### 4. Source build (optional)

The reproduction workflow uses bundled executables, but the compiler sources can also be rebuilt locally. To rebuild, check out [llvm-project](https://github.com/llvm/llvm-project) at commit `6146a88f60492b520a36f8f8f3231e15f3cc6082`, then run:

```sh
cmake -S /path/to/llvm-project/llvm -B /path/to/llvm-project/build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS="mlir;clang;lld" \
  -DLLVM_TARGETS_TO_BUILD="X86" -DLLVM_ENABLE_ASSERTIONS=ON
cmake --build /path/to/llvm-project/build -j 4
make build LLVM_ROOT=/path/to/llvm-project JOBS=4
```

Figure 7 uses Clang 14.0.6 and `kernel-opt`, while Figures 8 and 9 use `application-opt`.

### 5. Hardware tools (optional)

The archived hardware results use Synopsys Design Compiler L-2016.03-SP1, Cadence Innovus 20.10-p004_1 and ASAP7 libraries. These tools are separate from the Docker environment and are not required for `make figure12`. See [hardware setup and synthesis commands](hardware/README.md) for library corners, settings and invocation.

## Reproduction

### Docker

```sh
docker run --rm --platform linux/amd64 --network none \
  --user "$(id -u):$(id -g)" \
  --mount "type=bind,src=$(pwd)/docker-results,dst=/opt/aether/results" \
  -e RUN_TAG=run1 -e JOBS=4 -e TIMEOUT=240 aether-ae:latest
```

The default workflow checks saved results, reruns Aether for Figures 7 to 9, checks the hardware area and power reports, and exports Figure 12. PDFs are in `docker-results/run1/figures/`, with logs and mappings under `docker-results/run1/`.

Append `figures` after the image name to plot saved mappings, or `check` to recompute tables only. These modes write to `docker-results/figures/` and `docker-results/tables/`.

### Local execution

```sh
make check       # Recompute saved results and check reference values
make figures     # Plot saved results
make reproduce RUN=results/run1 JOBS=4 TIMEOUT=240
```

For individual experiments, use `make figure7`, `make applications` (Figures 8 and 9), or `make figure12` with the options shown above.

Saved-result tables and plots are in `results/tables/` and `results/figures/`, while fresh mappings are under `RUN/kernels/` and `RUN/applications/`. Both workflows place all four PDFs in `RUN/figures/` and hardware tables and checks in `RUN/layout/`. Local execution uses `results/run` unless a different `RUN` path is specified.

For either workflow, use a new `RUN_TAG` or `RUN` for each execution. `JOBS` controls parallelism, while `TIMEOUT` sets the per-stage limit in seconds. The default timeout is 240 seconds, which can be increased to 1800 for slower hosts or emulation. Direct script invocations accept the same setting through `--timeout`. Runs typically take a few minutes on a multicore workstation.

### Validation and success criteria

Full reproduction automatically runs the following checks:

| Script | Validation |
| --- | --- |
| `recount.py` | Recomputes kernel and application-stage metrics for comparison with `reference/figure7.csv` and `reference/figure9.csv`. The comparison uses an absolute tolerance of `1e-8`. Figure 8 Aether results use the same Full mappings as Figure 9. |
| `check_schedule.py` | Independently checks template bindings, occupancy modulo II, template mutual exclusion and at most one input event and one output event per PE per cycle. |
| `check_applications.py` | Checks schedules for every application and fusion stage. For Harris, LSTM and LLaMA, executes task IR before and after fusion with eight seeds (0 to 7). All argument buffers are compared with independent reference implementations. For ResNet, verifies that fusion leaves the IR byte-identical. |
| `check_hardware.py` | Recomputes Table II areas and shares, including tile categories, from archived area reports and DEF cell instances plus the cited SPM input. Cross-checks Section VI-F power and clock frequency against the postRouteOpt reports. |

A successful full run exits with code 0 and produces the following files. Here `RUN` is `results/run1` for the local example or `docker-results/run1` for Docker.

| Output under `RUN/` | Success marker |
| --- | --- |
| `kernels/tables/checks.json`, `applications/tables/checks.json`, `layout/checks.json` | `"passed": true` |
| `applications/application_checks.json` | `"passed": true` |
| `figures/figure7.pdf`, `figures/figure8.pdf`, `figures/figure9.pdf`, `figures/figure12.pdf` | All four PDFs generated |
| `container_run.json` (Docker) | `"status": "passed"` and all recorded commands have exit code 0 |

Kernel schedule-check details are saved in `kernels/figure7/<kernel>/Aether/check_schedule.log`. Running `make check` recounts saved results and writes its success record to `results/tables/checks.json`.

## Expected results

Arithmetic means over ten kernels or four applications:

| Series | Speedup | AE | Utilization |
| --- | ---: | ---: | ---: |
| Figure 7: Aether | 1.86 | 1.69 | 65.97% |
| Figure 8 / Figure 9 Full | 2.73 | 2.11 | 65.38% |
| Figure 9 DFG | 2.08 | 1.32 | 51.29% |
| Figure 9 +FU | 2.08 | 1.72 | 51.29% |

Key paper comparisons, computed from unrounded arithmetic means:

| Comparison | Expected result | Recomputed table under `RUN/` |
| --- | ---: | --- |
| Figure 7 homogeneous baseline → Aether utilization | 37.88% → 65.97% | `kernels/tables/figure7_homogeneous.csv`, `kernels/tables/figure7.csv` |
| Figure 8 Aether / reported DSAGEN speedup | 1.57× | `applications/tables/figure8.csv` |
| Figure 9 +FU / DFG AE | 1.30× | `applications/tables/figure9.csv` |
| Figure 9 Full / +FU speedup | 1.31× | `applications/tables/figure9.csv` |

The hardware checks reproduce Table II's tile area of **50292.6 µm²**, controller area of **37134.4 µm²**, total area of **89694.0 µm²** including the cited SPM, and all component shares. They also verify Section VI-F's power of **344.8 mW** at **800 MHz** against archived reports. Results are written to `RUN/layout/table2.csv`, `RUN/layout/tile_breakdown.csv` and `RUN/layout/hardware.json`. Figure 12 exports the saved layout. The [hardware numerical checks](hardware/README.md#numerical-checks) describe the source reports and tile classification rules. This workflow uses archived results without rerunning synthesis or place-and-route.

Experiment settings are recorded in `config/figure7.json` and `config/applications.json`, and fresh results are checked against `reference/`. Application unroll factors, mining parameters and fusion limits are read from `config/applications.json`. Figures 8 and 9 share the same Full application results.

## Evaluation details

DSAGEN, APEX and Plaid compiler optimizations and hardware designs are reimplemented within the same framework. The comparisons use a common 4×4 array, clock frequency, synthesis flow and compilation infrastructure, while retaining each method's customization strategy and multi-cycle execution model.

All experiments use a 4×4 array, with kernel speedup defined as baseline II / Aether II. Application speedup uses total cycles, summed as II × trip count across kernels. AE is speedup × baseline area / design area, using the supplied FU area model. Utilization counts mapped primitive operations, including fused bodies and overlapping operations, normalized by II × PE count. Application results are weighted by execution, and all reported utilization values are capped at 100%.

Multiple primitives within fused templates and overlapping operations are counted separately, so the raw primitive-operation density can exceed 100%.

The FU estimates in `config/area_model.json` and `data/area_model/fu_model.py` use a common cost scale named `historical_area_units`. This scale cancels in the baseline-area/design-area ratio, and AE for Figures 7 to 9 excludes controller, control-memory and crossbar overheads. These FU estimates are distinct from the ASAP7 physical area breakdown in Table II and are not whole-chip areas in µm². Workloads with four-lane integer vector operations include dedicated multiply and reduction resources in every compared design and its normalization baseline. These resources are estimated as four scalar multipliers and three adders per PE, respectively.

The workflow recompiles Aether workloads and uses saved mappings for Figure 7 baselines. Figure 8 baseline values are stored in `data/figure8/comparisons.csv`, including proportional estimates for APEX/DSAGEN AE and all three Harris DSAGEN metrics.

## Directory structure

| Directory | Contents |
| --- | --- |
| `bin/` | Executables and Clang 14 |
| `compiler/kernels/` | Compiler for individual C kernels through LLVM and MLIR |
| `compiler/applications/` | Compiler for applications supplied as multi-kernel MLIR |
| `config/` | Experiment parameters, architecture and area models |
| `data/` | Inputs, saved mappings, templates and layout geometry |
| `hardware/` | RTL, netlist and synthesis reports, described in the [hardware README](hardware/README.md) |
| `scripts/` | Compilation, result checks and plotting |
| `tests/` | Regression checks for FU area accounting |
| `figures/` | Plot styles |
| `reference/` | Expected results |

## License

Original Aether code is licensed under [Apache-2.0](LICENSE), while third-party components retain their respective licenses. LLVM/MLIR terms are included in [licenses/LLVM.txt](licenses/LLVM.txt), and bundled Clang 14 package notices are in `bin/clang14/root/usr/share/doc/*/copyright`. The repository license does not grant rights to proprietary EDA tools or standard-cell libraries.
