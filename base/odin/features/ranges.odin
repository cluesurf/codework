package main

import "core:fmt"

sum_even_range :: proc(start, stop, step: int) -> int {
	total := 0
	for n in start ..= stop {
		if (n - start) % step == 0 {
			total += n
		}
	}
	return total
}

main :: proc() {
	fmt.println(sum_even_range(2, 10, 2))
}
