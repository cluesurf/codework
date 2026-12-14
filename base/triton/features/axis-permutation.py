import triton
import triton.language as tl

@triton.jit
def permute_cube_kernel(in_ptr, out_ptr):
    i = tl.arange(0, 2)[:, None, None]
    j = tl.arange(0, 4)[None, :, None]
    k = tl.arange(0, 2)[None, None, :]
    mask = j < 3
    cube = tl.load(in_ptr + i * 6 + j * 2 + k, mask=mask, other=0)
    permuted = tl.permute(cube, (1, 0, 2))
    p_offs = tl.arange(0, 4)[:, None, None] * 4 + tl.arange(0, 2)[None, :, None] * 2 + k
    tl.store(out_ptr + p_offs, permuted, mask=tl.arange(0, 4)[:, None, None] < 3)
