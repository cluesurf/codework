package main

import "core:fmt"

stringify_value :: proc(value: $T) -> int {
	when T == string {
		return len(value)
	} else {
		return int(value) + 1
	}
}

main :: proc() {
	fmt.println(stringify_value("hello"), stringify_value(10))
}
