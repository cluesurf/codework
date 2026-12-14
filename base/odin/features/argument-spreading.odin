package main

import "core:fmt"

sum_three :: proc(values: ..int) -> int {
	assert(len(values) == 3)
	return values[0] + values[1] + values[2]
}

main :: proc() {
	numbers := [3]int{4, 5, 6}
	other := [3]int{10, -3, 2}
	fmt.println(sum_three(..numbers[:]), sum_three(..other[:]))
}
