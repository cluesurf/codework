import taichi as ti

ti.init(arch=ti.cpu)

@ti.func
def divmod_pair(dividend: ti.i32, divisor: ti.i32):
    return dividend // divisor, dividend % divisor

@ti.kernel
def run_divmod(a: ti.i32, b: ti.i32) -> ti.types.vector(2, ti.i32):
    q, r = divmod_pair(a, b)
    return ti.math.ivec2(q, r)

quotient, remainder = run_divmod(17, 5)
print(quotient, remainder)
