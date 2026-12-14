package main

import "core:fmt"

sum_powers_below :: proc(limit: int) -> int {
	total := 0
	for x := 1; x < limit; x *= 2 {
		total += x
	}
	return total
}

main :: proc() {
	fmt.println(sum_powers_below(100), sum_powers_below(10))
}
