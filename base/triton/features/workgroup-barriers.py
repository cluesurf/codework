import triton
import triton.language as tl

@triton.jit
def neighbor_sum_kernel(in_ptr, scratch_ptr, out_ptr):
    tid = tl.arange(0, 4)
    tl.store(scratch_ptr + tid, tl.load(in_ptr + tid))
    tl.debug_barrier()
    cur = tl.load(scratch_ptr + tid)
    nxt = tl.load(scratch_ptr + ((tid + 1) % 4))
    tl.store(out_ptr + tid, cur + nxt)
