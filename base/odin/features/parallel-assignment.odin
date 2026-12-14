package main

import "core:fmt"

swap :: proc(first, second: int) -> (int, int) {
	a, b := first, second
	a, b = b, a
	return a, b
}

main :: proc() {
	left, right := swap(1, 2)
	fmt.println(left, right)
}
