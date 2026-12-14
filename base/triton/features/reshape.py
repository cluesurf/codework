import triton
import triton.language as tl

@triton.jit
def reshape_tile_kernel(in_ptr, out_2x4_ptr, out_4x2_ptr):
    vec = tl.load(in_ptr + tl.arange(0, 8))
    mat_2x4 = tl.reshape(vec, (2, 4))
    mat_4x2 = tl.reshape(mat_2x4, (4, 2))
    r2 = tl.arange(0, 2)[:, None] * 4 + tl.arange(0, 4)[None, :]
    r4 = tl.arange(0, 4)[:, None] * 2 + tl.arange(0, 2)[None, :]
    tl.store(out_2x4_ptr + r2, mat_2x4)
    tl.store(out_4x2_ptr + r4, mat_4x2)
