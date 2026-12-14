# MATLAB

MATLAB is a dynamically typed numerical computing language built around dense, column-major double-precision matrices and a JIT-compiled execution engine with copy-on-write value semantics. Programs execute inside the MATLAB runtime (`matlab -batch`) and can also be inspected or run in compatible GNU Octave installations.

## Implementation notes

- Implements seven core benchmarks (`01-hello-world` through `06-expression-evaluator` plus `08-image-processing`) using only base MATLAB functions with zero add-on toolboxes.
- Each benchmark isolates static algorithm methods inside `classdef code` in `code.m` and delegates CLI argument forwarding and `--iterations` loops to `test.m`.
- `02-prime-sieve` accumulates prime sums in `uint64` to preserve exact integer sums beyond 53-bit double precision. `05-matrix-multiplication` uses native BLAS-backed dense matrix multiplication (`A * B`). `08-image-processing` uses binary `fread`/`fwrite` and 2D array slicing for Gaussian blur and Sobel magnitude.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` is omitted because base MATLAB without the paid Parallel Computing Toolbox has no standard lightweight thread pool for concurrent HTTP requests with per-request deadlines. Headless `-batch` startup also carries significant virtual machine initialization cost.
