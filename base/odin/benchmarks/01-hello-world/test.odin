package main

import "core:fmt"

greeting :: proc() -> string {
	return "Hello, world!"
}

main :: proc() {
	fmt.println(greeting())
}
