import triton
import triton.language as tl

@triton.jit
def sum_squares_kernel(out_ptr):
    total = 0
    for i in tl.static_range(1, 6, 1):
        total += i * i
    tl.store(out_ptr, total)
