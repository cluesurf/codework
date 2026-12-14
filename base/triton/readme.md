# Triton

Triton is a Python-embedded tile-based GPU kernel language compiled through MLIR to PTX and AMDGCN. Rather than programming scalar threads and manual shared-memory barriers, authors operate on power-of-two blocks of elements with masked loads and stores while the compiler automates coalescing and shared-memory layout.

## Implementation notes

- Each `code.py` defines pure `@triton.jit` kernels and minimal launch helpers using `triton.language as tl`.
- Each `test.py` imports `code`, allocates deterministic PyTorch GPU tensors, invokes the kernel, and verifies numerical accuracy against PyTorch reference results.
- `03-matrix-multiply-tiled` uses `tl.dot` over `BLOCK_M x BLOCK_K` and `BLOCK_K x BLOCK_N` tiles with `fp32` accumulation.

## Trade-offs

- Block-level programming reduces shared-memory and barrier boilerplate dramatically compared to raw CUDA, while hiding low-level warp-specialization controls needed by some hand-tuned kernels and requiring a supported GPU runtime at execution time.
