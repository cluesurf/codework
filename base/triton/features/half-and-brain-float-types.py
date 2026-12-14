import triton
import triton.language as tl

@triton.jit
def half_float_kernel(sum_ptr, quant_ptr, size_ptr):
    a = tl.full((), 1.5, tl.float16)
    b = tl.full((), 2.25, tl.float16)
    q = tl.full((), 1000.5, tl.float16)
    tl.store(sum_ptr, a + b)
    tl.store(quant_ptr, q)
    tl.store(size_ptr, a.dtype.primitive_bitwidth // 8)
