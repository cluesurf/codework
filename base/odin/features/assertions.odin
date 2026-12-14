package main

import "core:fmt"

positive_ratio :: proc(numerator, denominator: int) -> int {
	assert(denominator > 0, "denominator must be positive")
	return numerator / denominator
}

main :: proc() {
	fmt.println(positive_ratio(10, 2))
}
