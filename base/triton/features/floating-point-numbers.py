import triton
import triton.language as tl

@triton.jit
def float_ops_kernel(out_ptr):
    radius = tl.full((), 2.5, tl.float64)
    area = 3.141592653589793 * radius * radius
    pos_inf = tl.full((), 1.0, tl.float64) / tl.full((), 0.0, tl.float64)
    nan_val = tl.full((), 0.0, tl.float64) / tl.full((), 0.0, tl.float64)
    tl.store(out_ptr + 0, area)
    tl.store(out_ptr + 1, pos_inf)
    tl.store(out_ptr + 2, nan_val)
