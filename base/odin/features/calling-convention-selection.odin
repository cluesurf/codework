package main

import "core:fmt"

add_integers :: proc "c" (left, right: i32) -> i32 {
	return left + right
}

invoke_c_binary :: proc(operation: proc "c" (i32, i32) -> i32, a, b: i32) -> i32 {
	return operation(a, b)
}

main :: proc() {
	fmt.println(invoke_c_binary(add_integers, 19, 23))
}
