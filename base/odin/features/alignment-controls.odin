package main

import "core:fmt"

Cache_Line_Counter :: struct #align(64) {
	count: i64,
}

main :: proc() {
	counter := Cache_Line_Counter{count = 1}
	fmt.println("align:", align_of(Cache_Line_Counter), "mod 64:", uintptr(&counter) % 64)
}
