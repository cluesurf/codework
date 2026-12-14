import triton
import triton.language as tl

# Doubles every scalar or tile element in a Triton device function
@triton.jit
def double_value(n):
    return 2 * n  # Multiply input by 2
