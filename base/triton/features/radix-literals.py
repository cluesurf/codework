import triton
import triton.language as tl

@triton.jit
def radix_check_kernel(out_ptr):
    b = 0b101010
    o = 0o52
    h = 0x2A
    tl.store(out_ptr, (b == o) & (o == h) & (h == 42))
