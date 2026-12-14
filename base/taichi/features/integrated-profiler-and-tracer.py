import taichi as ti

ti.init(arch=ti.cpu, kernel_profiler=True)

@ti.kernel
def fib(n: ti.i32) -> ti.i32:
    a, b = 0, 1
    ti.loop_config(serialize=True)
    for _ in range(n):
        a, b = b, a + b
    return a

ti.profiler.clear_kernel_profiler_info()
result = fib(30)
ti.profiler.print_kernel_profiler_info()
print(result)
