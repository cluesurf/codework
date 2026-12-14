package main

import "core:fmt"

// Returns twice the input integer.
double_value :: proc(n: int) -> int {
	return 2 * n // multiply input by 2
}

main :: proc() {
	fmt.println(double_value(6), double_value(-3))
}
