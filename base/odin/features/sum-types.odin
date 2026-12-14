package main

import "core:fmt"
import "core:math"

Circle :: struct {
	radius: f64,
}

Rectangle :: struct {
	width:  f64,
	height: f64,
}

Shape :: union {
	Circle,
	Rectangle,
}

area :: proc(shape: Shape) -> f64 {
	switch s in shape {
	case Circle:
		return math.PI * s.radius * s.radius
	case Rectangle:
		return s.width * s.height
	}
	return 0
}

main :: proc() {
	fmt.printf("%.5f %.1f\n", area(Circle{radius = 2.0}), area(Rectangle{width = 3.0, height = 4.0}))
}
