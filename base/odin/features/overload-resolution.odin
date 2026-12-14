package main

import "core:fmt"

describe_int :: proc(value: int) -> string {
	return fmt.tprintf("int: %d", value)
}

describe_string :: proc(value: string) -> string {
	return fmt.tprintf("text: %s", value)
}

describe_pair :: proc(first, second: int) -> string {
	return fmt.tprintf("pair: %d", first + second)
}

describe :: proc{
	describe_int,
	describe_string,
	describe_pair,
}

main :: proc() {
	fmt.println(describe(42))
	fmt.println(describe("hi"))
	fmt.println(describe(3, 4))
}
