# CUDA

CUDA is NVIDIA's C++ extension for SIMT GPU programming, combining host control code and `__global__` device kernels in one translation unit with explicit thread-block hierarchies, `__shared__` memory, and warp-level synchronization.

## Implementation notes

- Each benchmark keeps pure `__global__` device kernels in `code.cu` and puts host buffer allocation, deterministic input generation, kernel launch configuration, and CPU reference verification inside `test.cu`.
- `02-parallel-reduction` performs a two-stage tree reduction inside block `__shared__` memory with `__syncthreads()` barriers before writing per-block partial sums.
- `03-matrix-multiply-tiled` uses 16x16 shared-memory tiles with zero-padded out-of-bounds loads so non-multiple matrix sizes remain exact.
- `04-sobel-2d-stencil` clamps neighborhood coordinates to `[0, width - 1]` and `[0, height - 1]` before accumulating horizontal and vertical 3x3 gradients.

## Trade-offs

- Direct control over shared memory, occupancy, and synchronization delivers high throughput on NVIDIA GPUs, while binding code to a single GPU vendor and requiring manual host-device memory management.
