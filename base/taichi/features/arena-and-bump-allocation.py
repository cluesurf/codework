import taichi as ti

ti.init(arch=ti.cpu)

@ti.dataclass
class Node:
    tag: ti.i32
    value: ti.i32

fb = ti.FieldsBuilder()
nodes = Node.field()
fb.dense(ti.i, 3).place(nodes)
arena = fb.finalize()

@ti.kernel
def build_tokens():
    for i in range(3):
        nodes[i] = Node(tag=i + 1, value=(i + 1) * 10)

build_tokens()
print([nodes[i].value for i in range(3)])
arena.destroy()
