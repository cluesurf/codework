package main

import "core:fmt"

halvings :: proc(start: int) -> int {
	n := start
	steps := 0
	for n > 1 {
		n /= 2
		steps += 1
	}
	return steps
}

main :: proc() {
	fmt.println(halvings(16), halvings(1))
}
