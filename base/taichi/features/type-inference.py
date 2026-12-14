import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def sum_doubled() -> ti.i32:
    xs = ti.math.ivec3(1, 2, 3)
    total = 0
    for i in ti.static(range(3)):
        doubled = xs[i] * 2
        total += doubled
    return total

print(sum_doubled())
