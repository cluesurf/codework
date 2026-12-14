package main

import "core:fmt"

call_counter: int

get_index :: proc() -> int {
	call_counter += 1
	return 1
}

bump_slot :: proc(counts: []int, index_fn: proc() -> int) {
	counts[index_fn()] += 5
}

main :: proc() {
	counts := [2]int{10, 20}
	bump_slot(counts[:], get_index)
	fmt.println(counts, "calls:", call_counter)
}
