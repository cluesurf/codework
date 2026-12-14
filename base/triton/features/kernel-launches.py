import torch
import triton
import triton.language as tl

@triton.jit
def scale_array(data_ptr, factor, n_elements, BLOCK_SIZE: tl.constexpr):
    gid = tl.program_id(0) * BLOCK_SIZE + tl.arange(0, BLOCK_SIZE)
    mask = gid < n_elements
    vals = tl.load(data_ptr + gid, mask=mask)
    tl.store(data_ptr + gid, vals * factor, mask=mask)

data = torch.arange(1, 9, device="cuda", dtype=torch.int32)
scale_array[(2,)](data, 3, 8, BLOCK_SIZE=4)
