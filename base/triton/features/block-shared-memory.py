import triton
import triton.language as tl

@triton.jit
def reverse_block_kernel(in_ptr, scratch_ptr, out_ptr):
    tid = tl.arange(0, 4)
    tl.store(scratch_ptr + tid, tl.load(in_ptr + tid))
    tl.debug_barrier()
    reversed_vals = tl.load(scratch_ptr + (3 - tid))
    tl.store(out_ptr + tid, reversed_vals)
