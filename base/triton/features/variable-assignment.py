import triton
import triton.language as tl

@triton.jit
def update_score_kernel(out_ptr):
    score = 10
    score = score + 15
    score = 40
    tl.store(out_ptr, score)
