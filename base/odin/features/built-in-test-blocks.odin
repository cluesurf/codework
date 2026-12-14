// Run directly with Odin's built-in test runner: odin test .
package main

import "core:testing"

add :: proc(a, b: int) -> int {
	return a + b
}

@(test)
test_adds_integers :: proc(t: ^testing.T) {
	testing.expect_value(t, add(2, 3), 5)
}
