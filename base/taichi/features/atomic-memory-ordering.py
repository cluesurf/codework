import taichi as ti

ti.init(arch=ti.cpu)
payload = ti.field(dtype=ti.i32, shape=())
ready = ti.field(dtype=ti.i32, shape=())

@ti.kernel
def publish_payload():
    payload[None] = 42
    ti.atomic_exch(ready[None], 1)

@ti.kernel
def consume_payload() -> ti.i32:
    observed = 0
    if ti.atomic_add(ready[None], 0) == 1:
        observed = payload[None]
    return observed

publish_payload()
print(consume_payload())
