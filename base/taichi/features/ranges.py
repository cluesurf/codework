import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def sum_evens() -> ti.i32:
    total = 0
    for i in range(5):
        total += 2 + 2 * i
    return total

stepped = sum(range(2, 11, 2))
print(stepped, sum_evens())
