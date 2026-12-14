// Build a fully static executable with zero shared-library dependencies:
// odin build hello.odin -file -o:speed -extra-linker-flags:"-static" -out:hello
package main

import "core:fmt"

main :: proc() {
	fmt.println("Hello, Ada!")
}
