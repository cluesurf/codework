package main

import "core:fmt"

main :: proc() {
	left := 3 << u32(2)
	signed: i32 = -16
	arith_right := signed >> u32(2)
	logical_right := (transmute(u32)signed) >> u32(2)
	fmt.println(left, arith_right, logical_right)
}
