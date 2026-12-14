import taichi as ti

ti.init(arch=ti.cpu)
mat = ti.field(dtype=ti.i32)
ti.root.pointer(ti.ij, 4).place(mat)

mat[0, 1] = 5
mat[2, 3] = 7
mat[3, 0] = 2

@ti.kernel
def sum_active() -> ti.i32:
    total = 0
    for i, j in mat:
        total += mat[i, j]
    return total

print(sum_active())
