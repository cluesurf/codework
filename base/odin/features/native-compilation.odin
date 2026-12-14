// Compile directly to a standalone native binary:
// odin build hello.odin -file -o:speed -out:hello
package main

import "core:fmt"

main :: proc() {
	fmt.println("Hello, Ada!")
}
