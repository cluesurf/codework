import triton
import triton.language as tl

@triton.jit
def first_or_default_kernel(items_ptr, n_elements, fallback, out_ptr):
    # Triton specializes the kernel for any element dtype T of items_ptr
    first = tl.load(items_ptr, mask=n_elements > 0, other=fallback)
    tl.store(out_ptr, first)
