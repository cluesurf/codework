import torch
import triton
import triton.language as tl

@triton.jit
def sum100_kernel(out_ptr):
    offs = tl.arange(0, 128) + 1
    total = tl.sum(tl.where(offs <= 100, offs, 0), axis=0)
    tl.store(out_ptr, total)

out = torch.empty(1, device="cuda", dtype=torch.int32)
ms = triton.testing.do_bench(lambda: sum100_kernel[(1,)](out))
print(f"sum100: {ms:.4f} ms")
