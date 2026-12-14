package main

import "core:fmt"

main :: proc() {
	left := #simd[4]f32{1, 2, 3, 4}
	right := #simd[4]f32{5, 6, 7, 8}
	sum := left + right
	fmt.println(sum)
}
