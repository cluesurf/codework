import taichi as ti

ti.init(arch=ti.cpu)
xs = ti.field(dtype=ti.i32, shape=6)
ys = ti.field(dtype=ti.i32, shape=6)
for idx, v in enumerate([1, 2, 3, 4, 5, 6]):
    xs[idx] = v

@ti.kernel
def square_all():
    for i in xs:
        ys[i] = xs[i] * xs[i]

square_all()
print(ys.to_numpy().tolist())
