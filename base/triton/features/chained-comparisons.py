import triton
import triton.language as tl

def in_range(score: int) -> bool:
    return 0 < score <= 100

@triton.jit
def in_range_kernel(score_ptr, out_ptr):
    score = tl.load(score_ptr)
    tl.store(out_ptr, (score > 0) & (score <= 100))
