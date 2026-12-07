# Aether-HPCA'27-AE

Artifact for Figures 7, 8, 9 and 12, including compiler sources, toolchains, workloads, saved mappings and plotting scripts.

| Figure | Experiment | Command |
| --- | --- | --- |
| 7 | Ten individual kernels | `make figure7` |
| 8, 9 | Four applications and fusion-stage ablations | `make applications` |
| 12 | Saved layout and DEF area calculation | `make figure12` |

## Setup

### 1. Requirements

- Git and Git LFS.
- Docker with daemon access, or Ubuntu 24.04 x86-64.
- Approximately 4 CPU cores and 8 GB RAM. Reserve at least 10 GB of disk space for the checkout, Docker image and one run; building LLVM requires additional resources.

Native x86-64 is recommended. ARM hosts require `linux/amd64` emulation and may need a longer timeout. Setup requires network access; experiments run offline.

### 2. Clone

Install Git LFS, then clone the repository:

```sh
git lfs install
git clone https://github.com/HobbitQia/Aether.git
cd Aether
git lfs pull
```

Do not skip `git lfs pull`: several bundled executables exceed 160 MB. Missing LFS downloads leave pointer files in place of binaries and cause Docker's executable version checks, such as `bin/kernel-opt --version`, to fail.

Run all subsequent commands from the repository root. Choose Docker or local setup.

### 3a. Docker

```sh
docker build --platform linux/amd64 -t aether-ae:latest .
mkdir -p docker-results
```

The Ubuntu 24.04 image includes the toolchains and plotting dependencies.

### 3b. Local installation

The bundled binaries require glibc ≥ 2.38 and GLIBCXX ≥ 3.4.30. Python 3.10 or newer is required; the scripts use only the standard library. The local workflow was checked on Ubuntu 24.04.4 with Python 3.12.3.

```sh
sudo apt-get update
sudo apt-get install python3 make libstdc++6 zlib1g libffi8 libedit2 libtinfo6 \
  libxml2 texlive-latex-extra texlive-pictures texlive-fonts-recommended
```

### 4. Source build (optional)

Reproduction uses the bundled executables. To rebuild, check out [llvm-project](https://github.com/llvm/llvm-project) at commit `6146a88f60492b520a36f8f8f3231e15f3cc6082`, then run:

```sh
cmake -S /path/to/llvm-project/llvm -B /path/to/llvm-project/build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS="mlir;clang;lld" \
  -DLLVM_TARGETS_TO_BUILD="X86" -DLLVM_ENABLE_ASSERTIONS=ON
cmake --build /path/to/llvm-project/build -j 4
make build LLVM_ROOT=/path/to/llvm-project JOBS=4
```

Figure 7 uses Clang 14.0.6 and `kernel-opt`; Figures 8/9 use `application-opt`.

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

The default workflow checks saved results, reruns Aether for Figures 7–9 and exports Figure 12. PDFs are in `docker-results/run1/figures/`; logs and mappings are under `docker-results/run1/`.

Append `figures` after the image name to plot saved mappings, or `check` to recompute tables only. These modes write to `docker-results/figures/` and `docker-results/tables/`.

### Local execution

```sh
make check       # Recompute saved results and check reference values
make figures     # Plot saved results
make reproduce RUN=results/run1 JOBS=4 TIMEOUT=240
```

Saved-result tables and plots are in `results/tables/` and `results/figures/`. Fresh mappings are under `RUN/kernels/` and `RUN/applications/`. Both workflows place all four PDFs in `RUN/figures/`; Figure 12 geometry checks are in `RUN/layout/`. The default local `RUN` is `results/run`.

For either workflow, use a new `RUN_TAG` or `RUN` for each execution. `JOBS` controls parallelism; `TIMEOUT` is the per-stage limit in seconds. The default is 240; use 1800 for slower hosts or emulation. Direct scripts accept `--timeout`. Runs typically take a few minutes on a multicore workstation.

### Validation and success criteria

Full reproduction automatically runs three checks:

| Script | Validation |
| --- | --- |
| `recount.py` | Recomputes mapping metrics and compares kernel and application-stage results with `reference/figure7.csv` and `reference/figure9.csv`, using an absolute tolerance of `1e-8`. Figure 8 Aether results use the same Full mappings as Figure 9. |
| `check_schedule.py` | Independently checks template bindings, occupancy modulo II, template mutual exclusion and at most one input event and one output event per PE per cycle. |
| `check_applications.py` | Checks all application-stage schedules. For Harris, LSTM and LLaMA, executes the task IR before and after fusion with eight seeds (0–7) and compares all argument buffers with independent reference implementations. For ResNet, verifies that fusion leaves the IR byte-identical. |

A successful full run exits with code 0 and produces the following files. Here `RUN` is `results/run1` for the local example or `docker-results/run1` for Docker.

| Output under `RUN/` | Success marker |
| --- | --- |
| `kernels/tables/checks.json`, `applications/tables/checks.json`, `layout/checks.json` | `"passed": true` |
| `applications/application_checks.json` | `"passed": true` |
| `figures/figure7.pdf`, `figures/figure8.pdf`, `figures/figure9.pdf`, `figures/figure12.pdf` | All four PDFs generated |
| `container_run.json` (Docker) | `"status": "passed"` and all recorded commands have exit code 0 |

Kernel schedule-check details are saved in `kernels/figure7/<kernel>/Aether/check_schedule.log`. `make check` only recounts saved results; its success record is `results/tables/checks.json`.

## Expected results

Arithmetic means over ten kernels or four applications:

| Series | Speedup | AE | Utilization |
| --- | ---: | ---: | ---: |
| Figure 7: Aether | 1.86 | 1.68 | 65.97% |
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

Figure 12 exports the saved post-route layout and verifies a DEF die area of **306701.05 µm²**; synthesis and place-and-route are not rerun.

Settings are in `config/figure7.json` and `config/applications.json`. Fresh results are checked against `reference/`. Figures 8 and 9 share the same Full application results.

## Metrics and comparison data

All experiments use a 4×4 array. Kernel speedup is baseline II / Aether II; application speedup uses total cycles, summed as II × trip count across kernels. AE is speedup × baseline area / design area, using the supplied FU area model. Utilization counts mapped primitive operations, including fused bodies and overlapping operations, normalized by II × PE count, weighted by execution within each application and capped at 100%.

Multiple primitives within fused templates and overlapping operations are counted separately, so the raw primitive-operation density can exceed 100%. For example, Aether's `spmv` mapping has a raw value of 126.25%, reported as 100%; both values are retained in `reference/figure7.csv`.

The FU estimates in `config/area_model.json` and `data/area_model/fu_model.py` use a common cost scale (`historical_area_units`), which cancels in the baseline-area/design-area ratio. AE for Figures 7–9 excludes controller, control-memory and crossbar overheads. These FU estimates are distinct from the ASAP7 physical area breakdown in Table II and are not whole-chip areas in µm².

Aether workloads are recompiled. Figure 7 baselines use saved mappings. Figure 8 baselines are in `data/figure8/comparisons.csv`: APEX/DSAGEN AE includes proportional estimates. Harris DSAGEN metrics are also proportional estimates: each current Aether metric is multiplied by the corresponding reference DSAGEN/Aether ratio in `data/figure8/harris_dsagen_ratio.csv`; these values are not fresh DSAGEN measurements.

## Directory structure

| Directory | Contents |
| --- | --- |
| `bin/` | Executables and Clang 14 |
| `compiler/kernels/` | Compiler for individual C kernels through LLVM and MLIR |
| `compiler/applications/` | Compiler for applications supplied as multi-kernel MLIR |
| `config/` | Experiment parameters, architecture and area models |
| `data/` | Inputs, saved mappings, templates and layout geometry |
| `hardware/` | RTL, netlist and synthesis reports; see [hardware README](hardware/README.md) |
| `scripts/` | Compilation, result checks and plotting |
| `figures/` | Plot styles |
| `reference/` | Expected results |

## License

Original Aether code is licensed under [Apache-2.0](LICENSE). Third-party components retain their respective licenses. LLVM/MLIR terms are included in [licenses/LLVM.txt](licenses/LLVM.txt); bundled Clang 14 package notices are in `bin/clang14/root/usr/share/doc/*/copyright`. The repository license does not grant rights to proprietary EDA tools or standard-cell libraries.
