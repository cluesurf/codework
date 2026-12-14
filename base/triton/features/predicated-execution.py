import triton
import triton.language as tl

@triton.jit
def clamp_positive_kernel(in_ptr, out_ptr, n_elements, BLOCK: tl.constexpr = 4):
    offs = tl.arange(0, BLOCK)
    mask = offs < n_elements
    x = tl.load(in_ptr + offs, mask=mask)
    # Lowers to predicated selp / v_cndmask with zero branches
    clamped = tl.where(x > 0, x, 0)
    tl.store(out_ptr + offs, clamped, mask=mask)
