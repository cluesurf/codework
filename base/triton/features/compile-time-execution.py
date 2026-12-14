import triton
import triton.language as tl

@triton.jit
def factorial_ct(N: tl.constexpr):
    acc = 1
    for i in tl.static_range(1, N + 1):
        acc = acc * i
    return acc

@triton.jit
def emit_fact6_kernel(out_ptr):
    # Unrolled and constant-folded to immediate 720 at compile time
    tl.store(out_ptr, factorial_ct(6))
