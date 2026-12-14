import torch
import triton
import triton.language as tl

@triton.jit
def sum_step_kernel(out_ptr, n_elements, BLOCK: tl.constexpr = 1024):
    total = 0
    for start in range(0, n_elements, BLOCK):
        offs = start + tl.arange(0, BLOCK) + 1
        total += tl.sum(tl.where(offs <= n_elements, offs, 0), axis=0)
    tl.store(out_ptr, total)

out = torch.empty(1, device="cuda", dtype=torch.int64)
compiled = sum_step_kernel[(1,)](out, 100000)
