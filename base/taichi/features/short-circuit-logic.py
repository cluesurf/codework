import taichi as ti

ti.init(arch=ti.cpu, short_circuit_operators=True)
probe_count = ti.field(dtype=ti.i32, shape=())

@ti.func
def safe_divides(divisor: ti.i32, dividend: ti.i32) -> ti.i32:
    return (divisor != 0) and (dividend % divisor == 0)

@ti.func
def probe_side_effect() -> ti.i32:
    probe_count[None] += 1
    return 1

@ti.kernel
def check() -> ti.types.vector(2, ti.i32):
    a = safe_divides(0, 10)
    b = 1 or probe_side_effect()
    return ti.math.ivec2(a, b)

print(check(), probe_count[None])
