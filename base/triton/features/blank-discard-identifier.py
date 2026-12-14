import triton
import triton.language as tl

@triton.jit
def second_value(pair):
    _, second = pair
    return second

@triton.jit
def unpack_kernel(a_ptr, b_ptr, out_ptr):
    pair = (tl.load(a_ptr), tl.load(b_ptr))
    tl.store(out_ptr, second_value(pair))
