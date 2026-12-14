package main

import "core:fmt"

LIMIT :: 10

take_int32 :: proc(x: i32) -> i32 {
	return x
}

take_float64 :: proc(y: f64) -> f64 {
	return y
}

main :: proc() {
	fmt.println(take_int32(LIMIT), take_float64(LIMIT))
}
