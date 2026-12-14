package main

import "core:fmt"

MAX_RETRIES :: 3

total_attempts :: proc(extra: int) -> int {
	return MAX_RETRIES + extra
}

main :: proc() {
	fmt.println(total_attempts(2))
}
