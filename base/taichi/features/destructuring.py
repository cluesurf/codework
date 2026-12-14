import taichi as ti

ti.init(arch=ti.cpu)

point = ti.math.vec2(3.0, 4.0)
x, y = point.x, point.y
name, score = ("Ada", 42)
print(x, y, name, score)
