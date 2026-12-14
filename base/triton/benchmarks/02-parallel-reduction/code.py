import triton
import triton.language as tl


@triton.jit
def parallel_reduction_kernel(
    input_pointer,
    partial_pointer,
    count,
    BLOCK_SIZE: tl.constexpr,
):
    program_id = tl.program_id(axis=0)
    offsets = program_id * BLOCK_SIZE + tl.arange(0, BLOCK_SIZE)
    mask = offsets < count
    values = tl.load(input_pointer + offsets, mask=mask, other=0.0)
    block_sum = tl.sum(values, axis=0)
    tl.store(partial_pointer + program_id, block_sum)


def launch_parallel_reduction(input_tensor, block_size: int = 1024):
    import torch

    count = input_tensor.numel()
    blocks = triton.cdiv(count, block_size)
    partials = torch.empty((blocks,), device=input_tensor.device, dtype=input_tensor.dtype)
    parallel_reduction_kernel[(blocks,)](input_tensor, partials, count, BLOCK_SIZE=block_size)
    return partials
