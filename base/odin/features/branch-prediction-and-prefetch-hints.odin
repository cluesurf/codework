package main

import "base:intrinsics"
import "core:fmt"

sum_non_zero :: proc(items: []int) -> int {
	total := 0
	for item, index in items {
		if index + 8 < len(items) {
			intrinsics.prefetch_read_data(&items[index + 8], 3)
		}
		if intrinsics.expect(item != 0, true) {
			total += item
		}
	}
	return total
}

main :: proc() {
	items := [6]int{3, 0, 5, 2, 0, 10}
	fmt.println(sum_non_zero(items[:]))
}
