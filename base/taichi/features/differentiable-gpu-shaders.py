import taichi as ti

ti.init(arch=ti.gpu)
x = ti.field(dtype=ti.f32, shape=(), needs_grad=True)
y = ti.field(dtype=ti.f32, shape=(), needs_grad=True)
loss = ti.field(dtype=ti.f32, shape=(), needs_grad=True)
x[None], y[None] = 4.0, 2.0

@ti.kernel
def compute_loss():
    loss[None] = x[None] * x[None] + 3.0 * y[None]

with ti.ad.Tape(loss=loss):
    compute_loss()

print(x.grad[None], y.grad[None])
