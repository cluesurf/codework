import taichi as ti

ti.init(arch=ti.cpu)

def factorial(n: int) -> int:
    return 1 if n <= 1 else n * factorial(n - 1)

@ti.kernel
def baked_factorial() -> ti.i32:
    return ti.static(factorial(6))

print(baked_factorial())
