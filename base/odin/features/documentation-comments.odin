package main

import "core:fmt"

// Computes twice the supplied integer value.
//
// Inputs:
// - n: The integer to double.
//
// Returns:
// - The product 2 * n.
double :: proc(n: int) -> int {
	return n * 2
}

main :: proc() {
	fmt.println(double(6))
}
