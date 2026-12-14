import ctypes
import torch
import triton
import triton.language as tl

libc = ctypes.CDLL("libc.so.6")
libc.strlen.argtypes = [ctypes.c_char_p]
libc.strlen.restype = ctypes.c_size_t
assert libc.strlen(b"hello") == 5

@triton.jit
def count_bytes_kernel(buf_ptr, out_ptr, N: tl.constexpr):
    # Triton automatically bridges torch.Tensor arguments to typed device pointers
    vals = tl.load(buf_ptr + tl.arange(0, N))
    tl.store(out_ptr, tl.sum((vals != 0).to(tl.int32), axis=0))
