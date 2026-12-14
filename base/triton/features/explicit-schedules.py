import triton
import triton.language as tl

@triton.autotune(
    configs=[triton.Config({"TILE_X": 4, "TILE_Y": 4}, num_warps=2, num_stages=2)],
    key=["width", "height"],
)
@triton.jit
def bright_kernel(in_ptr, out_ptr, width, height, TILE_X: tl.constexpr, TILE_Y: tl.constexpr):
    px = tl.program_id(0) * TILE_X + tl.arange(0, TILE_X)[None, :]
    py = tl.program_id(1) * TILE_Y + tl.arange(0, TILE_Y)[:, None]
    mask = (px < width) & (py < height)
    img = tl.load(in_ptr + py * width + px, mask=mask)
    tl.store(out_ptr + py * width + px, img * 2, mask=mask)
