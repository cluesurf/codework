package main

import "core:fmt"

parity_label :: proc(n: int) -> string {
	switch abs(n) % 2 {
	case 0:
		return "even"
	case 1:
		return "odd"
	case:
		unreachable()
	}
}

main :: proc() {
	fmt.println(parity_label(4), parity_label(7))
}
