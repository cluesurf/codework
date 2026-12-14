package main

import "core:fmt"

// Odin anonymous procedures are non-capturing, so compile-time $step specializes the adder.
make_adder :: proc($step: int) -> proc(int) -> int {
	return proc(value: int) -> int {
		return value + step
	}
}

main :: proc() {
	add_five := make_adder(5)
	fmt.println(add_five(7), make_adder(10)(3))
}
