import taichi as ti

ti.init(arch=ti.cpu)
x = ti.field(dtype=ti.f32, shape=(), needs_grad=True, needs_dual=True)
y = ti.field(dtype=ti.f32, shape=(), needs_grad=True, needs_dual=True)
out = ti.field(dtype=ti.f32, shape=(), needs_grad=True, needs_dual=True)
x[None], y[None] = 3.0, 2.0

@ti.kernel
def f():
    out[None] = x[None] * y[None] + x[None] * x[None]

with ti.ad.FwdMode(loss=out, param=x, seed=1.0):
    f()
jvp = out.dual[None]

with ti.ad.Tape(loss=out):
    f()
print(jvp, (x.grad[None], y.grad[None]))
