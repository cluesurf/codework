package main

import "core:fmt"

first_even :: proc(nums: []int) -> int {
	for n in nums {
		if n % 2 == 0 {
			return n
		}
	}
	return -1
}

main :: proc() {
	fmt.println(first_even([]int{1, 3, 8, 10}), first_even([]int{1, 3, 5}))
}
