package main

import "core:fmt"

divmod :: proc(dividend, divisor: int) -> (quotient, remainder: int) {
	return dividend / divisor, dividend % divisor
}

main :: proc() {
	q, r := divmod(17, 5)
	fmt.println(q, r)
}
