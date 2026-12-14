package main

import "core:fmt"

main :: proc() {
	count := 10
	ptr: ^int = &count
	ptr^ = 25
	fmt.println(count)
}
