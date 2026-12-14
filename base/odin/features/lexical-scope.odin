package main

import "core:fmt"

base := 10

add_base :: proc(x: int) -> int {
	return x + base
}

caller :: proc() -> int {
	base := 100
	_ = base
	return add_base(5)
}

main :: proc() {
	fmt.println(caller())
}
