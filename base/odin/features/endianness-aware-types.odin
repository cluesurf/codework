package main

import "core:fmt"

Network_Header :: struct {
	port: u16be,
}

main :: proc() {
	header := Network_Header{port = 0x1F90}
	raw := transmute([2]u8)header.port
	fmt.printf("[0x%02X, 0x%02X] -> %d\n", raw[0], raw[1], u16(header.port))
}
