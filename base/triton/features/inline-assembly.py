import triton
import triton.language as tl

@triton.jit
def add_asm_kernel(a_ptr, b_ptr, out_ptr):
    a = tl.load(a_ptr).to(tl.uint64)
    b = tl.load(b_ptr).to(tl.uint64)
    res = tl.inline_asm_elementwise(
        asm="add.u64 $0, $1, $2;",
        constraints="=l,l,l",
        args=[a, b],
        dtype=tl.uint64,
        is_pure=True,
        pack=1,
    )
    tl.store(out_ptr, res)
