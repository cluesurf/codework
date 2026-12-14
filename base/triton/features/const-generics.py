import triton
import triton.language as tl

@triton.jit
def fixed_vec_head_kernel(in_ptr, out_ptr, N: tl.constexpr):
    # Compile-time length N sizes the static register tile without heap allocation
    tl.static_assert(N > 0, "FixedVec length must be positive")
    offs = tl.arange(0, N)
    vec = tl.load(in_ptr + offs)
    head = tl.sum(tl.where(offs == 0, vec, 0), axis=0)
    tl.store(out_ptr, head)
