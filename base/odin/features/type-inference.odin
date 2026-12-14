package main

import "core:fmt"

main :: proc() {
	numbers := [3]int{1, 2, 3}
	total := 0
	for n in numbers {
		doubled := n * 2
		total += doubled
	}
	fmt.println(total)
}
