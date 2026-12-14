// OLS (Odin Language Server) provides hover signatures and go-to-definition for greet.
package main

import "core:fmt"

greet :: proc(name: string) -> string {
	return fmt.tprintf("Hello, %s!", name)
}

main :: proc() {
	fmt.println(greet("Ada"))
}
