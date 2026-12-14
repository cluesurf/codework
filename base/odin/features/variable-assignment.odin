package main

import "core:fmt"

compute_score :: proc() -> int {
	score := 10
	score = score + 15
	score = 40
	return score
}

main :: proc() {
	fmt.println(compute_score())
}
