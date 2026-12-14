package main

import "core:fmt"

main :: proc() {
	greeting := "Hello, \"world\"\n"
	fmt.print(greeting)
	fmt.println("length:", len(greeting))
}
