package main

import "core:fmt"

assert_positive :: proc(n: int, loc := #caller_location) -> (string, i32) {
	assert(n > 0, "value must be positive", loc)
	return loc.file_path, loc.line
}

main :: proc() {
	file, line := assert_positive(5)
	fmt.printf("%s:%d\n", file, line)
}
