import triton
import triton.language as tl

@triton.jit
def check_million_kernel(out_ptr):
    one_million: tl.constexpr = 1_000_000
    tl.store(out_ptr, one_million == 1000000)
