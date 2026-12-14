package main

import "core:fmt"

Particle :: struct {
	x, y, mass: f32,
}

main :: proc() {
	particles: #soa[4]Particle
	for i in 0 ..< 4 {
		particles[i] = Particle{x = f32(i + 1), y = 0, mass = 1}
	}
	for &x in particles.x {
		x += 10
	}
	fmt.println("particle[2].x:", particles[2].x, "x column:", particles.x)
}
