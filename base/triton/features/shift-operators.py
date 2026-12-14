import triton
import triton.language as tl

@triton.jit
def shift_kernel(out_ptr):
    left = tl.full((), 3, tl.int32) << 2
    arith_right = tl.full((), -16, tl.int32) >> 2
    bits = tl.full((), -16, tl.int32).to(tl.uint32, bitcast=True)
    logical_right = (bits >> 2).to(tl.int32, bitcast=True)
    tl.store(out_ptr + 0, left)
    tl.store(out_ptr + 1, arith_right)
    tl.store(out_ptr + 2, logical_right)
