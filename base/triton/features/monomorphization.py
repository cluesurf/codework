import triton
import triton.language as tl

@triton.jit
def add_pair_kernel(left_ptr, right_ptr, out_ptr):
    # Triton monomorphizes per concrete pointer dtype (int32 vs float64)
    left = tl.load(left_ptr)
    right = tl.load(right_ptr)
    tl.store(out_ptr, left + right)
