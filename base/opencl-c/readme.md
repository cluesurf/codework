# OpenCL C

OpenCL C is a vendor-neutral C99-derived compute kernel language targeting GPUs, CPUs, DSPs, and FPGAs. It makes hardware memory hierarchies explicit through `__global`, `__local`, `__constant`, and `__private` address-space qualifiers plus explicit work-group fences.

## Implementation notes

- Pure `__kernel` routines reside in `code.cl`, while `test.cl` includes `code.cl` and defines companion device-side verification kernels that validate analytical invariants into an atomic error counter.
- `02-parallel-reduction` reduces two global elements per work-item into `__local` memory synchronized with `barrier(CLK_LOCAL_MEM_FENCE)`.
- `03-matrix-multiply-tiled` tiles `16x16` blocks of matrices `A` and `B` in `__local` memory with out-of-bounds zero padding.
- `04-sobel-2d-stencil` uses built-in `clamp()` on pixel coordinates for border handling.

## Trade-offs

- Broad multi-vendor hardware portability comes with verbose host runtime setup in C or C++ and driver-dependent compiler optimization quality across vendors.
