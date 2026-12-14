package main

import "base:intrinsics"
import "core:fmt"

largest :: proc(first, second: $T) -> T where intrinsics.type_is_ordered(T) {
	return first if first >= second else second
}

main :: proc() {
	fmt.println(largest(7, 12))
	fmt.println(largest("apple", "pear"))
}
