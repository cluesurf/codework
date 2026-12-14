# Scientific, Hardware Description, and GPU Kernel Domain Pack

## GPU Kernels (`cuda`, `opencl-c`, `glsl`, `hlsl`, `wgsl`, `triton`)
- `01-vector-saxpy`: Compute `y[i] = a * x[i] + y[i]` with bounds guard.
- `02-parallel-reduction`: Workgroup/block sum reduction over `f32`/`f64` array using shared/local memory.
- `03-matrix-multiply-tiled`: Tiled `C = A * B` matrix multiplication with workgroup shared memory tiles.
- `04-sobel-2d-stencil`: 3x3 Sobel edge magnitude kernel with clamped border coordinates.

## Hardware Description (`verilog`, `systemverilog`, `vhdl`)
- `01-alu-combinational`: 32-bit combinational ALU supporting `ADD`, `SUB`, `AND`, `OR`, `XOR`, and zero flag.
- `02-fifo-sync`: Parameterized synchronous FIFO buffer with `full`, `empty`, push, and pop pointers.
- `03-crc32-pipeline`: Deterministic sequential CRC-32 accumulator with reset and valid strobe.

## Scientific / Statistical (`sas`, `stata`, `spss`, `wolfram-language`, `maple`, `idl`)
- `01-prime-sieve`: Sieve of Eratosthenes returning count, last prime, and 64-bit sum.
- `02-matrix-multiplication`: Dense `N x N` float matrix multiplication summary (trace, sum, corners).
- `03-group-summary`: Group observations by category and compute count, mean, median, and standard deviation.
