package main

import "core:fmt"
import "core:math"

hypotenuse :: proc(width, height: f64) -> f64 {
	square :: proc(value: f64) -> f64 {
		return value * value
	}
	return math.sqrt(square(width) + square(height))
}

main :: proc() {
	fmt.println(hypotenuse(3.0, 4.0), hypotenuse(5.0, 12.0))
}
