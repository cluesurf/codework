package main

import "core:fmt"
import "core:math"

Circle :: struct {
	radius: f64,
}

Rect :: struct {
	width:  f64,
	height: f64,
}

Shape :: union #no_nil {
	Circle,
	Rect,
}

area :: proc(shape: Shape) -> f64 {
	switch s in shape {
	case Circle:
		return math.PI * s.radius * s.radius
	case Rect:
		return s.width * s.height
	}
	unreachable()
}

main :: proc() {
	fmt.printf("%.5f %.1f\n", area(Circle{radius = 2.0}), area(Rect{width = 3.0, height = 4.0}))
}
