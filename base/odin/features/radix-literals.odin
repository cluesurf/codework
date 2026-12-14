package main

import "core:fmt"

main :: proc() {
	binary := 0b101010
	octal := 0o52
	hex := 0x2A
	fmt.println(binary == octal && octal == hex, binary, octal, hex)
}
