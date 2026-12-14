package main

import "core:fmt"

apply_twice :: proc(operation: proc(int) -> int, value: int) -> int {
	return operation(operation(value))
}

main :: proc() {
	add_three := proc(x: int) -> int { return x + 3 }
	double_it := proc(x: int) -> int { return x * 2 }
	fmt.println(apply_twice(add_three, 4), apply_twice(double_it, 3))
}
