import taichi as ti

ti.init(arch=ti.cpu)
n = 5
xs = ti.field(dtype=ti.i32, shape=n)
out = ti.field(dtype=ti.i32, shape=n)
for idx, v in enumerate([1, 2, 3, 4, 5]):
    xs[idx] = v

@ti.kernel
def window_sum():
    for i in range(n):
        left = xs[i - 1] if i > 0 else 0
        right = xs[i + 1] if i + 1 < n else 0
        out[i] = left + xs[i] + right

window_sum()
print(out.to_numpy().tolist())
