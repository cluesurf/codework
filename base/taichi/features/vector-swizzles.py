import taichi as ti

ti.init(arch=ti.cpu)

@ti.kernel
def swizzle_demo():
    color = ti.math.vec4(1.0, 0.5, 0.25, 1.0)
    swapped = color.bgr
    color.xy = ti.math.vec2(0.0, 1.0)
    print(swapped, color)

swizzle_demo()
