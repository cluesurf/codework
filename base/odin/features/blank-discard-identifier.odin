package main

import "core:fmt"

pair_values :: proc(first, second: $T) -> (T, T) {
	return first, second
}

second_value :: proc(first, second: $T) -> T {
	_, kept := pair_values(first, second)
	return kept
}

main :: proc() {
	fmt.println(second_value(10, 42))
	fmt.println(second_value("skip", "keep"))
}
