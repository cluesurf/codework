package main

import "base:intrinsics"
import "core:fmt"

main :: proc() {
	register_word: u32 = 0
	status_register := &register_word
	intrinsics.volatile_store(status_register, 0x1)
	intrinsics.volatile_store(status_register, 0x2)
	first := intrinsics.volatile_load(status_register)
	second := intrinsics.volatile_load(status_register)
	fmt.printf("0x%X 0x%X\n", first, second)
}
