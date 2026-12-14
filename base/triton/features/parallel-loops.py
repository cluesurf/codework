import triton
import triton.language as tl

@triton.jit
def square_parallel_kernel(xs_ptr, ys_ptr, n_elements, BLOCK: tl.constexpr = 8):
    pid = tl.program_id(axis=0)
    offs = pid * BLOCK + tl.arange(0, BLOCK)
    mask = offs < n_elements
    xs = tl.load(xs_ptr + offs, mask=mask)
    tl.store(ys_ptr + offs, xs * xs, mask=mask)
