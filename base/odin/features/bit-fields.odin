package main

import "core:fmt"

Packet_Flags :: bit_field u8 {
	version:  u8 | 3,
	priority: u8 | 2,
	active:   u8 | 1,
}

main :: proc() {
	flags := Packet_Flags{version = 5, priority = 3, active = 1}
	fmt.println(flags.version, flags.priority, flags.active, "size:", size_of(Packet_Flags))
}
