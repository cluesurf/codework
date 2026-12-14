import triton
import triton.language as tl

@triton.jit
def power_fixed(base, EXPONENT: tl.constexpr):
    result = 1
    for _ in tl.static_range(EXPONENT):
        result = result * base
    return result

@triton.jit
def run_powers_kernel(out_ptr):
    a = power_fixed(4, EXPONENT=3)  # Unrolled to 64
    b = power_fixed(2, EXPONENT=5)  # Unrolled to 32
    tl.store(out_ptr + 0, a)
    tl.store(out_ptr + 1, b)
