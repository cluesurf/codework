import taichi as ti

ti.init(arch=ti.cpu)
small = ti.field(dtype=ti.i8, shape=())
port = ti.field(dtype=ti.u16, shape=())
counter = ti.field(dtype=ti.i64, shape=())
small[None], port[None], counter[None] = 127, 65535, 1000000000000

for name, f in [("i8", small), ("u16", port), ("i64", counter)]:
    arr = f.to_numpy()
    print(name, arr.item(), arr.dtype.itemsize)
