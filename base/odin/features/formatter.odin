// Format deterministically in place with: odinfmt -w formatter.odin
package main

import "core:fmt"

greet :: proc(name: string) -> string {
	return fmt.tprintf("Hello, %s!", name)
}

main :: proc() {
	fmt.println(greet("Ada"))
}
