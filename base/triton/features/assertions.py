import triton
import triton.language as tl

@triton.jit
def positive_ratio_kernel(num_ptr, den_ptr, out_ptr):
    numerator = tl.load(num_ptr)
    denominator = tl.load(den_ptr)
    tl.device_assert(denominator > 0, "denominator must be positive")
    tl.store(out_ptr, numerator / denominator)
