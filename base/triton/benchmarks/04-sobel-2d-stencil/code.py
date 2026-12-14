import triton
import triton.language as tl


@triton.jit
def sobel_2d_stencil_kernel(
    input_pointer,
    output_pointer,
    width,
    height,
    BLOCK_X: tl.constexpr,
    BLOCK_Y: tl.constexpr,
):
    pid_x = tl.program_id(axis=0)
    pid_y = tl.program_id(axis=1)

    xs = pid_x * BLOCK_X + tl.arange(0, BLOCK_X)
    ys = pid_y * BLOCK_Y + tl.arange(0, BLOCK_Y)
    valid = (ys[:, None] < height) & (xs[None, :] < width)

    x_left = tl.maximum(xs - 1, 0)
    x_mid = tl.minimum(xs, width - 1)
    x_right = tl.minimum(xs + 1, width - 1)

    y_top = tl.maximum(ys - 1, 0)
    y_mid = tl.minimum(ys, height - 1)
    y_bottom = tl.minimum(ys + 1, height - 1)

    tl_val = tl.load(input_pointer + y_top[:, None] * width + x_left[None, :], mask=valid, other=0.0)
    tm_val = tl.load(input_pointer + y_top[:, None] * width + x_mid[None, :], mask=valid, other=0.0)
    tr_val = tl.load(input_pointer + y_top[:, None] * width + x_right[None, :], mask=valid, other=0.0)
    ml_val = tl.load(input_pointer + y_mid[:, None] * width + x_left[None, :], mask=valid, other=0.0)
    mr_val = tl.load(input_pointer + y_mid[:, None] * width + x_right[None, :], mask=valid, other=0.0)
    bl_val = tl.load(input_pointer + y_bottom[:, None] * width + x_left[None, :], mask=valid, other=0.0)
    bm_val = tl.load(input_pointer + y_bottom[:, None] * width + x_mid[None, :], mask=valid, other=0.0)
    br_val = tl.load(input_pointer + y_bottom[:, None] * width + x_right[None, :], mask=valid, other=0.0)

    gradient_x = -tl_val + tr_val - 2.0 * ml_val + 2.0 * mr_val - bl_val + br_val
    gradient_y = -tl_val - 2.0 * tm_val - tr_val + bl_val + 2.0 * bm_val + br_val
    magnitude = tl.sqrt(gradient_x * gradient_x + gradient_y * gradient_y)

    tl.store(output_pointer + ys[:, None] * width + xs[None, :], magnitude, mask=valid)


def launch_sobel_2d_stencil(image, block_x: int = 16, block_y: int = 16):
    import torch

    height, width = image.shape
    output = torch.empty_like(image)
    grid = (triton.cdiv(width, block_x), triton.cdiv(height, block_y))
    sobel_2d_stencil_kernel[grid](
        image,
        output,
        width,
        height,
        BLOCK_X=block_x,
        BLOCK_Y=block_y,
    )
    return output
