package main

import "core:fmt"

first_or_default :: proc(items: []$T, fallback: T) -> T {
	if len(items) > 0 {
		return items[0]
	}
	return fallback
}

main :: proc() {
	fmt.println(first_or_default([]int{10, 20}, 0))
	fmt.println(first_or_default([]string{}, "none"))
}
