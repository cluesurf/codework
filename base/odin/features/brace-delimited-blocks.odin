package main

import "core:fmt"

clamp :: proc(value, low, high: int) -> int {
	if value < low {
		return low
	}
	if value > high {
		return high
	}
	return value
}

main :: proc() {
	fmt.println(clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10))
}
