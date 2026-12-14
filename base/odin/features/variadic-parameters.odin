package main

import "core:fmt"

sum_all :: proc(values: ..int) -> int {
	total := 0
	for value in values {
		total += value
	}
	return total
}

main :: proc() {
	fmt.println(sum_all(1, 2, 3, 4), sum_all())
}
