import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def line_total(unit_price: ti.i32, quantity: ti.i32) -> ti.i32:
    return unit_price * quantity

print(line_total(15, 3))
