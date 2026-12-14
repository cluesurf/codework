import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def sum_squares() -> ti.i32:
    total = 0
    for i in range(1, 6):
        total += i * i
    return total

print(sum_squares())
