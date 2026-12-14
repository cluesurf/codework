import triton
import triton.language as tl

@triton.jit
def masked_sum_then_bump(vec_ptr, sum_ptr, n_elements, BLOCK: tl.constexpr):
    offs = tl.arange(0, BLOCK)
    mask = offs < n_elements
    vals = tl.load(vec_ptr + offs, mask=mask, other=0)
    tl.store(sum_ptr, tl.sum(vals, axis=0))
    tl.store(vec_ptr + offs, vals + 1, mask=mask)
