import taichi as ti

ti.init(arch=ti.cpu)
x = ti.field(dtype=ti.f32, shape=(), needs_grad=True)
y = ti.field(dtype=ti.f32, shape=(), needs_grad=True)
x[None] = 3.0

@ti.kernel
def compute():
    y[None] = x[None] ** 3 + 2.0 * x[None]

with ti.ad.Tape(loss=y):
    compute()

print(x.grad[None])
