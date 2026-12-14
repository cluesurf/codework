package main

import "core:fmt"

sum_values :: proc(values: []int) -> int {
	total := 0
	for value in values {
		total += value
	}
	return total
}

main :: proc() {
	items := [5]int{10, 20, 30, 40, 50}
	middle := items[1:4]
	fmt.println(sum_values(middle))
}
