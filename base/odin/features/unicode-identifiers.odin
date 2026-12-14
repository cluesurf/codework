package main

import "core:fmt"

circle_area :: proc(radius: f64) -> f64 {
	π := 3.14159
	δ := radius * radius
	return π * δ
}

main :: proc() {
	fmt.printf("%.5f %.5f\n", circle_area(2), circle_area(1))
}
