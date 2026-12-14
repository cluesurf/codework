import taichi as ti

ti.init(arch=ti.cpu)

base = 10

@ti.kernel
def add_base(x: ti.i32) -> ti.i32:
    return x + base

def caller() -> int:
    base = 100
    return add_base(5)

print(caller())
