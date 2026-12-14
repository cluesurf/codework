package main

import "core:fmt"

block_scope_demo :: proc() -> (int, int) {
	total := 10
	inner_total := 0
	{
		total := 25
		inner_total = total
	}
	return inner_total, total
}

main :: proc() {
	inner, outer := block_scope_demo()
	fmt.println(inner, outer)
}
