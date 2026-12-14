import math
import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def circle_area(radius: ti.f64) -> ti.f64:
    return 3.141592653589793 * radius * radius

@ti.kernel
def special_ieee(zero: ti.f64) -> ti.types.vector(2, ti.f64):
    return ti.math.vec2(1.0 / zero, zero / zero)

pos_inf, nan_val = special_ieee(0.0)
print(circle_area(2.5), math.isinf(pos_inf), nan_val != nan_val)
