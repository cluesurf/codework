import taichi as ti

ti.init(arch=ti.cpu)

# Doubles an integer inside a compiled Taichi kernel
@ti.kernel
def double_value(n: ti.i32) -> ti.i32:
    return 2 * n  # multiply input by 2

print(double_value(21))
