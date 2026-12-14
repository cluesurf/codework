package main

import "core:fmt"

sum_heap_array :: proc() -> int {
	ptr := new([4]int)
	ptr^ = {5, 10, 15, 20}
	total := 0
	for value in ptr^ {
		total += value
	}
	free(ptr)
	ptr = nil
	return total
}

main :: proc() {
	fmt.println(sum_heap_array())
}
