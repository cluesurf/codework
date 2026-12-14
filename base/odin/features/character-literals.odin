package main

import "core:fmt"

code_point :: proc(ch: rune) -> u32 {
	return u32(ch)
}

main :: proc() {
	letter: rune = 'A'
	omega: rune = 'Ω'
	fmt.println(code_point(letter), code_point(omega))
}
