import triton
import triton.language as tl

@triton.jit
def floor_div_kernel(out_ptr):
    pos_floor = 7 // 2
    neg_floor = -7 // 2
    tl.store(out_ptr + 0, pos_floor)   # 3
    tl.store(out_ptr + 1, neg_floor)   # -4 (rounds toward -inf, not -3)
