import triton
import triton.language as tl

@triton.jit
def add_four_f32_kernel(a_ptr, b_ptr, out_ptr):
    lanes = tl.arange(0, 4)
    a = tl.load(a_ptr + lanes).to(tl.float32)
    b = tl.load(b_ptr + lanes).to(tl.float32)
    res = tl.inline_asm_elementwise(
        asm="add.f32 $0, $1, $2;",
        constraints="=f,f,f",
        args=[a, b],
        dtype=tl.float32,
        is_pure=True,
        pack=1,
    )
    tl.store(out_ptr + lanes, res)
