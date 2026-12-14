package main

import "core:fmt"

main :: proc() {
	bonus := 5
	_ = bonus
	// All Odin procedure literals are non-capturing; using `bonus` inside fails to compile.
	double_value := proc(value: int) -> int {
		return value * 2
	}
	fmt.println(double_value(7))
}
