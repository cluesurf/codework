package main

import "core:fmt"

greet :: proc(name: string, punctuation := "!") -> string {
	return fmt.tprintf("Hello, %s%s", name, punctuation)
}

main :: proc() {
	fmt.println(greet("Ada"))
	fmt.println(greet("Ada", "?"))
}
