package main

import "core:fmt"

add_one :: proc(value: int) -> int {
	return value + 1
}

square :: proc(value: int) -> int {
	return value * value
}

apply_all :: proc(ops: []proc(int) -> int, start: int) -> int {
	current := start
	for op in ops {
		current = op(current)
	}
	return current
}

main :: proc() {
	pipeline := [2]proc(int) -> int{add_one, square}
	fmt.println(apply_all(pipeline[:], 3))
}
