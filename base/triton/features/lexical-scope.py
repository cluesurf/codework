import triton
import triton.language as tl

BASE: tl.constexpr = 10

@triton.jit
def add_base(x):
    return x + BASE

@triton.jit
def caller_kernel(out_ptr):
    BASE = 100
    # Resolves module-level BASE (10) inside add_base -> 15
    tl.store(out_ptr, add_base(5))
