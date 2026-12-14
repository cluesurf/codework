import triton
import triton.language as tl

@triton.jit
def producer_kernel(payload_ptr, ready_ptr):
    tl.store(payload_ptr, 42)
    tl.atomic_xchg(ready_ptr, 1, sem="release")

@triton.jit
def consumer_kernel(payload_ptr, ready_ptr, out_ptr):
    while tl.atomic_cas(ready_ptr, 1, 1, sem="acquire") != 1:
        pass
    tl.store(out_ptr, tl.load(payload_ptr))
