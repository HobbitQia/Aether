# Aether artifact: Figures 7, 8, 9 and 12

This artifact contains the selected workloads, compiler sources, executable
toolchains, mappings, area models and plotting scripts for these four figures.

| Figure | Reproduction entry | Output |
| --- | --- | --- |
| 7: kernel comparison | `make figure7` | Compile ten C kernels, map Aether, recompute speedup/AE/utilization and draw Figure 7 |
| 8: application comparison | `make applications` | Compile four Affine MLIR applications and draw Figure 8 |
| 9: fusion stages | `make applications` | Run DFG, +FU and Full with the selected settings and draw Figure 9 |
| 12: physical layout | `make figure12` | Export the saved post-route layout and check die area from the complete DEF |

## Clone the repository

Install Git LFS before cloning; the bundled compilers, large runtime libraries
and physical-design data are stored with Git LFS.

```sh
git lfs install
git clone https://github.com/HobbitQia/Aether.git
cd Aether
git lfs pull
```

## Docker quick start (recommended)

Install Docker Engine with access to its daemon. From this artifact directory:

```sh
docker build --platform linux/amd64 -t aether-ae:latest .
mkdir -p docker-results
docker run --rm --platform linux/amd64 --network none \
  --user "$(id -u):$(id -g)" \
  --mount "type=bind,src=$(pwd)/docker-results,dst=/opt/aether/results" \
  -e RUN_TAG=run1 -e JOBS=4 -e TIMEOUT=240 aether-ae:latest
```

The default command verifies the saved data, recompiles all Aether workloads
for Figures 7–9, checks their results, and exports Figure 12. All four PDFs are
collected in `docker-results/run1/figures/`. Logs, generated mappings, result
tables, package versions and execution metadata are retained under
`docker-results/run1/`. Use a new `RUN_TAG` for each run.

The image contains the artifact and its toolchains. Only the output directory
is mounted; existing host results are excluded from the image build context.
Image construction needs network access for Ubuntu packages. Experiments run
offline, with `--network none`, and do not require GPUs or privileged mode.
Allow approximately 4 CPU cores, 8 GB RAM and 5 GB free disk space for building
the image and retaining a run. On ARM hosts, `linux/amd64` requires emulation
and may take longer; native x86-64 is preferred. Increase the per-stage timeout
with `-e TIMEOUT=1800` when running under emulation.

To regenerate plots from saved mappings without rerunning compilation, append
`figures` to the `docker run` command. Append `check` for tables only. Both still
write logs and a `container_run.json` under the selected run directory; saved
plots are in `docker-results/figures/` and tables in `docker-results/tables/`.

The base image defaults to `ubuntu:24.04`. To use a specific base-image digest,
pass `--build-arg UBUNTU_IMAGE=ubuntu:24.04@sha256:<digest>` when building.
For an interactive shell, add `--entrypoint /bin/bash` before the image name
and use `-it`; the artifact is installed at `/opt/aether`.

## Requirements

- Ubuntu 24.04 x86-64; Python 3.10 or newer; GNU Make.
- Included binaries require glibc ≥ 2.38 and GLIBCXX ≥ 3.4.30, plus zlib and
  Clang's runtime libraries. The artifact was checked on Ubuntu 24.04.4 with
  Python 3.12.3. On older systems, build the compilers locally.
- For figures: `pdflatex`, PGFPlots 1.18, TikZ, `standalone` and Times fonts
  (on Ubuntu: `texlive-latex-extra texlive-pictures texlive-fonts-recommended`).
- Python scripts use the standard library only. The included executables allow
  the experiments to run without building LLVM or downloading dependencies.

On a minimal Ubuntu 24.04 installation, install the runtime and plotting tools:

```sh
sudo apt-get update
sudo apt-get install python3 make libstdc++6 zlib1g libffi8 libedit2 libtinfo6 \
  libxml2 texlive-latex-extra texlive-pictures texlive-fonts-recommended
```

## Quick start

From this directory:

```sh
make check       # Verify files and recompute tables from saved mappings
make figures     # Generate Figures 7, 8, 9 and 12 from those tables
make reproduce RUN=results/run1 JOBS=4 TIMEOUT=240
```

Use a new `RUN` directory for each execution. Fresh experiments save the exact
commands, intermediate IR, hardware configurations, maps, logs and comparison
checks. Figure 8 and Figure 9 share the same Full application results.
Expect the supplied selected experiments to take a few minutes on a multicore
Linux workstation; runtime depends on the host. Compilation stages default to a
240-second timeout per command and report failures explicitly. Set `TIMEOUT` to
a positive integer in seconds, for example `make reproduce RUN=results/run2 JOBS=4 TIMEOUT=1800`. Direct script calls accept `--timeout 1800`. The timeout
is per stage, not a limit on the entire experiment.

Generated saved-data tables are under `results/tables/`, and PDFs are under
`results/figures/`. Fresh Figure 7 results are under `RUN/kernels/`; fresh
application results are under `RUN/applications/`; their PDFs are under
`RUN/figures/`. Figure 12 is exported to `results/figures/figure12.pdf`.

## Expected results

Values below are arithmetic means over the ten kernels or four applications.

| Series | Speedup | AE | Utilization |
| --- | ---: | ---: | ---: |
| Figure 7: Aether | 1.86 | 1.68 | 65.97% |
| Figure 8 / Figure 9 Full | 2.73 | 2.11 | 65.38% |
| Figure 9 DFG | 2.08 | 1.32 | 51.29% |
| Figure 9 +FU | 2.08 | 1.72 | 51.29% |

Figure 12's DEF gives a die area of **306701.05 µm²**. Its PDF is the saved
post-route visualization; this entry does not rerun synthesis or place-and-route.

Per-workload settings are in `config/figure7.json` and `config/applications.json`.
Expected measurements are in `reference/`. The scripts compare fresh results
against these values before reporting success.

## Metrics and comparison data

Kernel speedup is baseline II / Aether II. Application cycles are the sum of
II × trip count across kernels; application speedup divides the saved
homogeneous baseline cycles by these cycles. AE is speedup × baseline area /
design area, using the supplied FU area model. Utilization counts primitive
operations, including fused bodies and overlapping operations, divided by
actual II × PE count, with execution weighting within each application and
a 100% cap. The array is 4×4.

Aether is rerun from source. Figure 7's comparison methods are recomputed from
saved mappings. Figure 8's comparison values are supplied in
`data/figure8/comparisons.csv`: APEX/DSAGEN AE includes proportional estimates,
and Harris DSAGEN's three metrics preserve the original DSAGEN/Aether ratios.
The CSV records these sources; `harris_dsagen_ratio.csv` contains the ratios.

## Files

- `bin/`: executables and pinned Clang 14 frontend.
- `compiler/`: kernel and application compiler snapshots used by the experiments.
- `config/`: selected parameters, architecture and area models.
- `data/`: selected inputs, saved mappings, hardware templates and layout geometry.
- `hardware/`: archived CGRA/tile RTL, revised netlist and synthesis reports; provenance in `hardware/SOURCE.json`.
- `scripts/`: compilation, metric calculation, checks and figure generation.
- `figures/`: the paper's plotting styles.
- `reference/`: expected per-workload values.
- `SOURCE.json`, `MANIFEST.json`: toolchain versions and source/data checksums.

## Building the compilers

The included binaries are sufficient for reproduction. To build from source,
use LLVM commit `6146a88f60492b520a36f8f8f3231e15f3cc6082` from
`https://github.com/llvm/llvm-project.git`, with MLIR, Clang and LLD enabled:

```sh
cmake -S /path/to/llvm-project/llvm -B /path/to/llvm-project/build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS="mlir;clang;lld" \
  -DLLVM_TARGETS_TO_BUILD="X86" -DLLVM_ENABLE_ASSERTIONS=ON
cmake --build /path/to/llvm-project/build -j 4
make build LLVM_ROOT=/path/to/llvm-project JOBS=4
```

Figure 7 uses the supplied Clang 14 frontend and `kernel-opt`; Figures 8/9 use
`application-opt`. Both compiler sources are included with their corresponding
experiment settings.
