import triton
import triton.language as tl
from triton.compiler import ASTSource, compile

@triton.jit
def hello_code_kernel(out_ptr, N: tl.constexpr):
    # Emits native GPU machine code (CUBIN/PTX) ahead of time via triton.compiler.compile
    offs = tl.arange(0, N)
    tl.store(out_ptr + offs, offs)

src = ASTSource(fn=hello_code_kernel, signature={"out_ptr": "*i32"}, constexprs={"N": 16})
compiled_binary = compile(src)
