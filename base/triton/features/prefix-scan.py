import triton
import triton.language as tl

@triton.jit
def prefix_sum_kernel(in_ptr, out_ptr, n_elements, BLOCK: tl.constexpr = 8):
    offs = tl.arange(0, BLOCK)
    mask = offs < n_elements
    vals = tl.load(in_ptr + offs, mask=mask, other=0)
    scanned = tl.cumsum(vals, axis=0)
    tl.store(out_ptr + offs, scanned, mask=mask)
