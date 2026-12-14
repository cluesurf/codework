package main

import "core:fmt"

sum_slice :: proc(values: []int) -> int {
	total := 0
	for value in values {
		total += value
	}
	return total
}

main :: proc() {
	data := [5]int{10, 20, 30, 40, 50}
	middle := data[1:4]
	fmt.println("sum:", sum_slice(middle), "same address:", &middle[0] == &data[1])
}
