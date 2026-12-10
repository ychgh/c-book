# C, Modern C++, and CUDA: A Sprint-Based Book

This open-source, interactive book progresses from C fundamentals and the memory
model to modern C++20/23, data structures and design patterns, and finally CUDA
C++ and GPU-accelerated computing. It connects host-side engineering to NVIDIA's
device programming and profiling workflows.

## Learning path

1. `part_01_c_foundations`: C, pointers, memory, ABI and C/C++ interoperability.
2. `part_02_modern_cpp_core`: RAII, move semantics, STL, concepts and ranges.
3. `part_03_dsa_and_patterns`: cache-friendly data structures, AoS vs SoA and patterns.
4. `part_04_cuda_fundamentals`: SIMT, grids, blocks, threads, unified memory, Thrust and CUB.
5. `part_05_hpc_and_gpu_patterns`: tiling, warps, CUDA Graphs, multi-GPU and Nsight.
6. `capstone_projects`: iterative projects combining host patterns and CUDA kernels.

The first sprint is available in `part_01_c_foundations/sprint_01_swap`; the
remaining parts are a curriculum roadmap, not yet complete chapters. Each sprint
starts with a Given-When-Then specification and failing tests before implementation.
See `docs/nvidia-resources.txt` for the official learning and profiling resources.

## Build and test

With CMake 3.24+ and C17/C++20 compilers:

```sh
cmake -S . -B build
cmake --build build
ctest --test-dir build --output-on-failure
```

CUDA is detected optionally: without `nvcc`, CPU examples and tests still build.
With a CUDA toolkit supporting C++20, the build also compiles a CUDA kernel;
no GPU is needed for this compile check. Use `-DBOOK_REQUIRE_CUDA=ON` to fail
configuration if CUDA is unavailable, `-DBOOK_ENABLE_CUDA=OFF` to disable it,
or set `-DCMAKE_CUDA_ARCHITECTURES=<architecture>` for your target (default 75).
For host sanitizers on GCC or Clang, add `-DBOOK_ENABLE_SANITIZERS=ON`. To opt
into C++23, add `-DCMAKE_CXX_STANDARD=23` with a supporting compiler. Catch2 3
is detected if installed for future chapters; the introductory tests use CTest
and require no external test framework.
