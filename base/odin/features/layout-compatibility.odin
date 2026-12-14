package main

import "core:fmt"

// Odin structs preserve declaration order and C ABI alignment by default.
Packet_Header :: struct {
	tag:    u8,
	flags:  u8,
	length: u16,
}

main :: proc() {
	fmt.println(
		"size:", size_of(Packet_Header),
		"offsets:",
		offset_of(Packet_Header, tag),
		offset_of(Packet_Header, flags),
		offset_of(Packet_Header, length),
	)
}
