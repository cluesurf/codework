package main

import "core:fmt"

sum_positive :: proc(items: []int) -> int {
	total := 0
	for item in items {
		if item < 0 {
			continue
		}
		total += item
	}
	return total
}

main :: proc() {
	items := [5]int{3, -1, 4, -2, 5}
	negatives := [2]int{-5, -1}
	fmt.println(sum_positive(items[:]), sum_positive(negatives[:]))
}
