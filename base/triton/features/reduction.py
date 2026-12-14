import triton
import triton.language as tl

@triton.jit
def reduce_matrix_kernel(mat_ptr, row_out_ptr, total_out_ptr):
    rows = tl.arange(0, 2)[:, None]
    cols = tl.arange(0, 4)[None, :]
    mask = cols < 3
    mat = tl.load(mat_ptr + rows * 3 + cols, mask=mask, other=0)
    row_sums = tl.sum(mat, axis=1)
    total = tl.sum(row_sums, axis=0)
    tl.store(row_out_ptr + tl.arange(0, 2), row_sums)
    tl.store(total_out_ptr, total)
