import taichi as ti

ti.init(arch=ti.cpu)
values = ti.field(dtype=ti.i32, shape=4)
for idx, v in enumerate([2, 4, 6, 8]):
    values[idx] = v

@ti.kernel
def sum_slice() -> ti.i32:
    total = 0
    for i in values:
        total += values[i]
    return total

@ti.kernel
def scale_in_place(factor: ti.i32):
    for i in values:
        values[i] *= factor

print(sum_slice())
scale_in_place(2)
print(sum_slice())
