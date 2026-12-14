package main

import "core:fmt"

main :: proc() {
	badge := "\u03BB \U0001F680"
	fmt.println(badge)
	for scalar in badge {
		fmt.printf("0x%04X ", u32(scalar))
	}
	fmt.println()
}
