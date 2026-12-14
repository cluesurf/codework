import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def sum_step(n: ti.i32) -> ti.i64:
    total = ti.i64(0)
    for i in range(1, n + 1):
        total += ti.i64(i)
    return total

first_run = sum_step(100000)
hot_run = sum_step(100000)
print(first_run, hot_run)
