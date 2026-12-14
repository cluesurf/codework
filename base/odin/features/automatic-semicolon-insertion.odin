package main

import "core:fmt"

format_total :: proc(price, tax: int) -> int {
	subtotal := price
	total := subtotal + tax
	return total
}

main :: proc() {
	fmt.println(format_total(100, 8))
	fmt.println(format_total(25, 0))
}
