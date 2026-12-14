package main

import "core:fmt"

read_at :: proc(nums: []int, index: int) -> int {
	return nums[index]
}

main :: proc() {
	nums := [3]int{10, 20, 30}
	fmt.println(read_at(nums[:], 2))
	// Calling read_at(nums[:], 5) traps at runtime with an out-of-bounds panic.
}
