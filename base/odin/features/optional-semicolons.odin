package main

import "core:fmt"

sum_pair :: proc(a, b: int) -> int {
	left := a + 1
	right := b + 1
	return left + right
}

main :: proc() {
	fmt.println(sum_pair(3, 4), sum_pair(0, 0))
}
