package main

import "core:fmt"

line_total :: proc(unit_price: int, quantity: int) -> int {
	return unit_price * quantity
}

main :: proc() {
	fmt.println(line_total(15, 3))
}
