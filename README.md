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
- Approximately 4 CPU cores, 8 GB RAM and 5 GB disk space for the Docker image and one run. Building LLVM requires additional resources.

Native x86-64 is recommended. ARM hosts require `linux/amd64` emulation and may need a longer timeout. Setup requires network access; experiments run offline.

### 2. Clone

Install Git LFS, then clone the repository:

```sh
git lfs install
git clone https://github.com/HobbitQia/Aether.git
cd Aether
git lfs pull
```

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

The archived hardware results use Synopsys Design Compiler L-2016.03-SP1, Cadence Innovus 20.10-p004_1 and the ASAP7 RVT TT library. These tools are separate from the Docker environment and are not required for `make figure12`. See [hardware setup and synthesis commands](hardware/README.md) for settings and invocation.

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

Saved-result tables and plots are in `results/tables/` and `results/figures/`. Fresh mappings are under `RUN/kernels/` and `RUN/applications/`, with PDFs in `RUN/figures/`. Figure 12 is exported to `results/figures/figure12.pdf`.

For either workflow, use a new `RUN_TAG` or `RUN` for each execution. `JOBS` controls parallelism; `TIMEOUT` is the per-stage limit in seconds. The default is 240; use 1800 for slower hosts or emulation. Direct scripts accept `--timeout`. Runs typically take a few minutes on a multicore workstation.

## Expected results

Arithmetic means over ten kernels or four applications:

| Series | Speedup | AE | Utilization |
| --- | ---: | ---: | ---: |
| Figure 7: Aether | 1.86 | 1.68 | 65.97% |
| Figure 8 / Figure 9 Full | 2.73 | 2.11 | 65.38% |
| Figure 9 DFG | 2.08 | 1.32 | 51.29% |
| Figure 9 +FU | 2.08 | 1.72 | 51.29% |

Figure 12 exports the saved post-route layout and verifies a DEF die area of **306701.05 µm²**; synthesis and place-and-route are not rerun.

Settings are in `config/figure7.json` and `config/applications.json`. Fresh results are checked against `reference/`. Figures 8 and 9 share the same Full application results.

## Metrics and comparison data

All experiments use a 4×4 array. Kernel speedup is baseline II / Aether II; application speedup uses total cycles, summed as II × trip count across kernels. AE is speedup × baseline area / design area, using the supplied FU area model. Utilization counts mapped primitive operations, including fused bodies and overlapping operations, normalized by II × PE count, weighted by execution within each application and capped at 100%.

Aether workloads are recompiled. Figure 7 baselines use saved mappings. Figure 8 baselines are in `data/figure8/comparisons.csv`: APEX/DSAGEN AE includes proportional estimates, and Harris DSAGEN preserves the original DSAGEN/Aether ratios recorded in `harris_dsagen_ratio.csv`.

## Directory structure

| Directory | Contents |
| --- | --- |
| `bin/` | Executables and Clang 14 |
| `compiler/` | Kernel and application compiler sources |
| `config/` | Experiment parameters, architecture and area models |
| `data/` | Inputs, saved mappings, templates and layout geometry |
| `hardware/` | RTL, netlist and synthesis reports; see [hardware README](hardware/README.md) |
| `scripts/` | Compilation, result checks and plotting |
| `figures/` | Plot styles |
| `reference/` | Expected results |
