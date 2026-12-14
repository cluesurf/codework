package main

import "core:fmt"

main :: proc() {
	small: i8 = 127
	port: u16 = 65535
	counter: i64 = 1_000_000_000_000
	fmt.println(small, size_of(i8), port, size_of(u16), counter, size_of(i64))
}
