import taichi as ti

ti.init(arch=ti.gpu)
data = ti.field(dtype=ti.i32, shape=8)
for idx in range(8):
    data[idx] = idx + 1

@ti.kernel
def scale_array(factor: ti.i32):
    ti.loop_config(block_dim=4)
    for global_id in range(8):
        data[global_id] *= factor

scale_array(3)
print(data.to_numpy().tolist())
