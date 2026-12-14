import triton
import triton.language as tl

@triton.jit
def overwrite_raw_ptr_kernel(count_ptr, out_ptr):
    tl.store(count_ptr, 25)
    updated = tl.load(count_ptr)
    tl.store(out_ptr, updated)
