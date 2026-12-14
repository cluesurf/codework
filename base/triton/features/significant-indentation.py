import triton
import triton.language as tl

@triton.jit
def classify_sign_kernel(in_ptr, out_ptr):
    n = tl.load(in_ptr)
    if n > 0:
        code = 1
    elif n < 0:
        code = -1
    else:
        code = 0
    tl.store(out_ptr, code)

def classify_sign(n: int) -> str:
    if n > 0:
        return "positive"
    elif n < 0:
        return "negative"
    else:
        return "zero"
