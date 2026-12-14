import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def run_bitwise() -> ti.types.vector(4, ti.i32):
    mask_a = 0b1100
    mask_b = 0b1010
    return ti.math.ivec4(
        mask_a & mask_b,
        mask_a | mask_b,
        mask_a ^ mask_b,
        (~mask_a) & 0b1111,
    )

print(run_bitwise())
