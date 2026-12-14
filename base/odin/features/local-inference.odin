package main

import "core:fmt"

summarize :: proc() -> int {
	count := 42
	scores := [2]f64{1.5, 2.5}
	return count + len(scores)
}

main :: proc() {
	fmt.println(summarize())
}
