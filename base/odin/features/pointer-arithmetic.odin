package main

import "base:intrinsics"
import "core:fmt"

main :: proc() {
	values := [4]int{10, 20, 30, 40}
	ptr := &values[0]
	third := intrinsics.ptr_offset(ptr, 2)^
	diff := intrinsics.ptr_sub(intrinsics.ptr_offset(ptr, 3), ptr)
	fmt.println("*(ptr + 2):", third, "diff:", diff)
}
