import triton
import triton.language as tl

@triton.jit
def add_vec4_kernel(a_ptr, b_ptr, out_ptr):
    lanes = tl.arange(0, 4)
    a = tl.load(a_ptr + lanes).to(tl.float32)
    b = tl.load(b_ptr + lanes).to(tl.float32)
    tl.store(out_ptr + lanes, a + b)
