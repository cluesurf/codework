package main

import "core:fmt"

sum_scratch :: proc() -> int {
	scratch: [4]u8 = ---
	for i in 0 ..< len(scratch) {
		scratch[i] = u8(i + 1)
	}
	total := 0
	for value in scratch {
		total += int(value)
	}
	return total
}

main :: proc() {
	fmt.println(sum_scratch())
}
