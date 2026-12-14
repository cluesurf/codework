import triton
import triton.language as tl

@triton.jit
def fixed_widths_kernel(sizes_ptr):
    small = tl.full((), 127, tl.int8)
    port = tl.full((), 65535, tl.uint16)
    counter = tl.full((), 1000000000000, tl.int64)
    tl.store(sizes_ptr + 0, small.dtype.primitive_bitwidth // 8)
    tl.store(sizes_ptr + 1, port.dtype.primitive_bitwidth // 8)
    tl.store(sizes_ptr + 2, counter.dtype.primitive_bitwidth // 8)
