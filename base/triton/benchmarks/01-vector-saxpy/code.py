import triton
import triton.language as tl


@triton.jit
def vector_saxpy_kernel(
    x_pointer,
    y_pointer,
    alpha,
    count,
    BLOCK_SIZE: tl.constexpr,
):
    program_id = tl.program_id(axis=0)
    offsets = program_id * BLOCK_SIZE + tl.arange(0, BLOCK_SIZE)
    mask = offsets < count
    x_values = tl.load(x_pointer + offsets, mask=mask, other=0.0)
    y_values = tl.load(y_pointer + offsets, mask=mask, other=0.0)
    result = alpha * x_values + y_values
    tl.store(y_pointer + offsets, result, mask=mask)


def launch_vector_saxpy(alpha: float, x_tensor, y_tensor, block_size: int = 1024):
    count = y_tensor.numel()
    grid = (triton.cdiv(count, block_size),)
    vector_saxpy_kernel[grid](x_tensor, y_tensor, alpha, count, BLOCK_SIZE=block_size)
    return y_tensor
