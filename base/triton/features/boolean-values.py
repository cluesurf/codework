import triton
import triton.language as tl

@triton.jit
def bool_logic_kernel(out_ptr):
    is_ready = tl.full((), True, tl.int1)
    has_error = tl.full((), False, tl.int1)
    ok = is_ready & (~has_error)
    bad = (~is_ready) | has_error
    tl.store(out_ptr + 0, ok)
    tl.store(out_ptr + 1, bad)
