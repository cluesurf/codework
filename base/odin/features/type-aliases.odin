package main

import "core:fmt"

Point_2D :: [2]f64

manhattan :: proc(p: Point_2D) -> f64 {
	return abs(p[0]) + abs(p[1])
}

main :: proc() {
	raw_pair := [2]f64{3.0, 4.0}
	fmt.println(manhattan(raw_pair))
}
