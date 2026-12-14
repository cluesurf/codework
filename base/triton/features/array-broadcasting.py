import triton
import triton.language as tl

@triton.jit
def add_row_bias_kernel(mat_ptr, bias_ptr, out_ptr):
    rows = tl.arange(0, 2)[:, None]
    cols = tl.arange(0, 2)[None, :]
    mat = tl.load(mat_ptr + rows * 2 + cols)
    bias = tl.load(bias_ptr + tl.arange(0, 2))
    result = mat + bias[None, :]
    tl.store(out_ptr + rows * 2 + cols, result)
