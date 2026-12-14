import triton
import triton.language as tl

@triton.jit
def sum_doubled_kernel(in_ptr, out_ptr, n_elements, BLOCK: tl.constexpr = 4):
    offs = tl.arange(0, BLOCK)
    values = tl.load(in_ptr + offs, mask=offs < n_elements, other=0)
    doubled = values * 2
    total = tl.sum(doubled, axis=0)
    tl.store(out_ptr, total)
