import taichi as ti

ti.init(arch=ti.cpu)

@ti.dataclass
class Particle:
    x: ti.f32
    y: ti.f32
    mass: ti.f32

particles = Particle.field()
ti.root.dense(ti.i, 4).place(particles.x)
ti.root.dense(ti.i, 4).place(particles.y)
ti.root.dense(ti.i, 4).place(particles.mass)

@ti.kernel
def advance_x(dx: ti.f32):
    for i in range(4):
        particles.x[i] = ti.cast(i, ti.f32) + dx

advance_x(1.5)
print(particles[2].x)
