package main

import "core:fmt"

add_pair :: proc(left, right: $T) -> T {
	return left + right
}

main :: proc() {
	int_sum := add_pair(i32(4), i32(7))
	float_sum := add_pair(f64(1.5), f64(3.0))
	fmt.println(int_sum, size_of(int_sum), float_sum, size_of(float_sum))
}
