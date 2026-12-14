package main

import "core:fmt"

Float_Bits :: struct #raw_union {
	f:    f32,
	bits: u32,
}

main :: proc() {
	value := Float_Bits{f = 1.0}
	fmt.printf("0x%08X size=%d\n", value.bits, size_of(Float_Bits))
}
