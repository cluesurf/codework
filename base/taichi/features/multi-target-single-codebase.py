import taichi as ti

def greet(name: str) -> str:
    return f"Hello, {name}!"

@ti.kernel
def fill_codes(out: ti.types.ndarray(dtype=ti.i32, ndim=1)):
    for i in out:
        out[i] = i + 1

for backend in (ti.vulkan, ti.x64):
    ti.init(arch=backend)
    mod = ti.aot.Module(arch=backend)
    mod.add_kernel(fill_codes, template_args={"out": ti.ndarray(ti.i32, shape=(4,))})
    mod.save(f"./build_{backend}")
print(greet("Ada"))
