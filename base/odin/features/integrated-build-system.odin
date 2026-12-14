// Build directly from the package folder with Odin's native toolchain:
// odin build ./src -out:greet-cli -o:speed
package main

import "core:fmt"

greet :: proc(name: string) -> string {
	return fmt.tprintf("Hello, %s!", name)
}

main :: proc() {
	fmt.println(greet("Ada"))
}
