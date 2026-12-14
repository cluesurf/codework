package main

import "core:fmt"

// Fixed-width integer arithmetic in Odin wraps modulo 2^N without trapping.
wrapping_add :: proc(left, right: u8) -> u8 {
	return left + right
}

wrapping_sub :: proc(left, right: u8) -> u8 {
	return left - right
}

main :: proc() {
	fmt.println(wrapping_add(250, 10), wrapping_sub(2, 5))
}
