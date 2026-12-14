import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def halvings(n: ti.i32) -> ti.i32:
    steps = 0
    current = n
    while current > 1:
        current //= 2
        steps += 1
    return steps

print(halvings(1), halvings(16))
