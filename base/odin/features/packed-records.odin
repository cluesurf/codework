package main

import "core:fmt"

Header :: struct {
	tag: u8,
	id:  u32,
}

Packed_Header :: struct #packed {
	tag: u8,
	id:  u32,
}

main :: proc() {
	fmt.println("Header:", size_of(Header), "Packed_Header:", size_of(Packed_Header))
}
