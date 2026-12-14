import taichi as ti

ti.init(arch=ti.gpu)
inp = ti.field(dtype=ti.i32, shape=4)
out = ti.field(dtype=ti.i32, shape=4)
for idx, v in enumerate([10, 20, 30, 40]):
    inp[idx] = v

@ti.kernel
def reverse_block():
    ti.loop_config(block_dim=4)
    for tid in range(4):
        scratch = ti.simt.block.SharedArray((4,), ti.i32)
        scratch[tid] = inp[tid]
        ti.simt.block.sync()
        out[tid] = scratch[3 - tid]

reverse_block()
print(out.to_numpy().tolist())
