package main

import "core:fmt"

main :: proc() {
	first: complex128 = 3 + 4i
	second: complex128 = 1 - 2i
	sum := first + second
	product := first * second
	magnitude := abs(first)
	fmt.println(sum, product, magnitude)
}
