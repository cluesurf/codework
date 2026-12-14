import triton
import triton.language as tl

MAX_RETRIES: tl.constexpr = 3

@triton.jit
def total_attempts_kernel(extra_ptr, out_ptr, MAX_RETRIES: tl.constexpr = 3):
    extra = tl.load(extra_ptr)
    tl.store(out_ptr, MAX_RETRIES + extra)
