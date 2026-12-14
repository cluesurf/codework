import triton
import triton.language as tl

# Pyright / Pylance LSP resolves hover signature and go-to-definition
def greet(name: str) -> str:
    return f"Hello, {name}!"

@triton.jit
def scale_kernel(x_ptr, out_ptr, factor: tl.constexpr):
    x = tl.load(x_ptr)
    tl.store(out_ptr, x * factor)
