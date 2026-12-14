import triton
import triton.language as tl

@triton.jit
def bitwise_kernel(out_ptr):
    mask_a = tl.full((), 0b1100, tl.int32)
    mask_b = tl.full((), 0b1010, tl.int32)
    tl.store(out_ptr + 0, mask_a & mask_b)
    tl.store(out_ptr + 1, mask_a | mask_b)
    tl.store(out_ptr + 2, mask_a ^ mask_b)
    tl.store(out_ptr + 3, (~mask_a) & 0b1111)
