# Repository instructions

This is an interactive, open-source C/C++ and NVIDIA CUDA C++ book. Guide readers
from beginner C fundamentals and the memory model through modern C++20/23, STL,
data structures and design patterns, then to template metaprogramming, lock-free
concurrency, CUDA and GPU-accelerated computing. Connect host-side techniques to
the CUDA programming model, NVIDIA best practices and Nsight profiling.

## Organization

- `part_01_c_foundations/`: memory, pointers, ABI and C/C++ interoperability.
- `part_02_modern_cpp_core/`: RAII, move semantics, concepts, ranges and STL.
- `part_03_dsa_and_patterns/`: cache-friendly DSA, AoS vs SoA and design patterns.
- `part_04_cuda_fundamentals/`: SIMT, threads, blocks, grids, unified memory,
  Thrust and CUB.
- `part_05_hpc_and_gpu_patterns/`: shared-memory tiling, warp primitives,
  CUDA Graphs, multi-GPU and Nsight tuning.
- `capstone_projects/`: end-to-end host C++ and CUDA projects.
- `docs/`: narrative, diagrams and NVIDIA resource maps.
- `cmake/`: shared compiler, sanitizer and test setup.

Organize chapters as small, independently understandable sprints. Introduce each
behavior with a Given-When-Then specification and a failing test before the
implementation; iterate in small TDD/BDD steps, then explain the result and
tradeoffs. Keep examples correct and runnable, and include edge cases and relevant
tests. Distinguish roadmap material from implemented lessons.

Use the root CMake/CTest build, C17 for C and C++20 by default (C++23 is opt-in).
Keep CUDA optional for CPU-only learners, and do not require a GPU merely to
configure or run host tests. CUDA-specific runtime tests must be gated on actual
device availability. Use `book_options` for host warnings and optional sanitizers;
Catch2 3 may be used when installed. Link to the official NVIDIA resources in
`docs/nvidia-resources.txt` when explaining CUDA and profiling workflows.
