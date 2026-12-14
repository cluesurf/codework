import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def power_precedence() -> ti.types.vector(2, ti.i32):
    right_assoc = 2 ** 3 ** 2
    neg_power = -2 ** 2
    return ti.math.ivec2(right_assoc, neg_power)

print(power_precedence())
