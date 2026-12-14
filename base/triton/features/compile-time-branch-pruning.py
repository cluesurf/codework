import triton
import triton.language as tl

@triton.jit
def stringify_value(value: tl.constexpr, IS_STR: tl.constexpr):
    if IS_STR:
        return len(value)
    else:
        return value + 1

@triton.jit
def branch_prune_kernel(out_ptr):
    tl.store(out_ptr + 0, stringify_value("hello", IS_STR=True))
    tl.store(out_ptr + 1, stringify_value(10, IS_STR=False))
