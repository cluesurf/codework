import taichi as ti

ti.init(arch=ti.cpu)
vals = ti.field(dtype=ti.f16, shape=4)

@ti.kernel
def run_fp16():
    vals[0] = ti.f16(1.5)
    vals[1] = ti.f16(2.25)
    vals[2] = vals[0] + vals[1]
    vals[3] = ti.f16(1000.5)

run_fp16()
arr = vals.to_numpy()
print(arr[2], arr[3], arr.dtype.itemsize)
