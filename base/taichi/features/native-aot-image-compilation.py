import taichi as ti

ti.init(arch=ti.vulkan)

@ti.kernel
def emit_hello(out: ti.types.ndarray(dtype=ti.u8, ndim=1)):
    msg = ti.static([ord(c) for c in "Hello, Ada!"])
    for i in ti.static(range(len(msg))):
        out[i] = msg[i]

mod = ti.aot.Module(arch=ti.vulkan)
mod.add_kernel(emit_hello, template_args={"out": ti.ndarray(ti.u8, shape=(11,))})
mod.save("./aot_hello")
