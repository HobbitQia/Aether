PYTHON ?= python3
JOBS ?= 4
TIMEOUT ?= 240
RUN ?= results/run
.DEFAULT_GOAL := figures
.PHONY: check figures figure7 applications figure12 reproduce build

check:
	$(PYTHON) -m unittest discover -s tests
	$(PYTHON) scripts/recount.py

figures: check
	$(PYTHON) scripts/plot.py

figure7:
	$(PYTHON) scripts/reproduce_figure7.py --output $(RUN)/kernels --jobs $(JOBS) --timeout $(TIMEOUT)
	$(PYTHON) scripts/plot.py --tables $(RUN)/kernels/tables --output $(RUN)/figures --figures 7

applications:
	$(PYTHON) scripts/reproduce_applications.py --output $(RUN)/applications --jobs $(JOBS) --timeout $(TIMEOUT)
	$(PYTHON) scripts/plot.py --tables $(RUN)/applications/tables --output $(RUN)/figures --figures 8 9

figure12:
	$(PYTHON) scripts/recount.py --figures 12 --output $(RUN)/layout
	$(PYTHON) scripts/plot.py --figures 12 --output $(RUN)/figures

reproduce: check
	$(MAKE) figure7 applications figure12

build:
	@test -n "$(LLVM_ROOT)" || (echo 'Set LLVM_ROOT to the pinned llvm-project checkout with build/'; exit 1)
	cmake -S compiler/kernels -B build/kernels -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_COMPILER="$(LLVM_ROOT)/build/bin/clang++" -DCMAKE_C_COMPILER="$(LLVM_ROOT)/build/bin/clang" -DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=lld -DLLVM_DIR="$(LLVM_ROOT)/build/lib/cmake/llvm" -DMLIR_DIR="$(LLVM_ROOT)/build/lib/cmake/mlir"
	cmake --build build/kernels --target mlir-neura-opt -j $(JOBS)
	cmake -S compiler/applications -B build/applications -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_COMPILER="$(LLVM_ROOT)/build/bin/clang++" -DCMAKE_C_COMPILER="$(LLVM_ROOT)/build/bin/clang" -DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=lld -DLLVM_DIR="$(LLVM_ROOT)/build/lib/cmake/llvm" -DMLIR_DIR="$(LLVM_ROOT)/build/lib/cmake/mlir"
	cmake --build build/applications --target mlir-neura-opt -j $(JOBS)
	cp build/kernels/tools/mlir-neura-opt/mlir-neura-opt bin/kernel-opt
	cp build/applications/tools/mlir-neura-opt/mlir-neura-opt bin/application-opt
