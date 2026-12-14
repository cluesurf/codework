import taichi as ti

ti.init(arch=ti.cpu)

items = ti.field(dtype=ti.i32, shape=5)
for idx, val in enumerate([3, -1, 4, -2, 5]):
    items[idx] = val

@ti.kernel
def sum_positive() -> ti.i32:
    total = 0
    for i in range(5):
        if items[i] < 0:
            continue
        total += items[i]
    return total

print(sum_positive())
