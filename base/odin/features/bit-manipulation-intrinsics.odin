package main

import "base:intrinsics"
import "core:fmt"
import "core:math/bits"

inspect_bits :: proc(value: u32) -> (popcount: u32, leading_zeros: u32, rotated: u32) {
	return intrinsics.count_ones(value), intrinsics.count_leading_zeros(value), bits.rotate_left32(value, 4)
}

main :: proc() {
	pop, clz, rol := inspect_bits(0x000000F5)
	fmt.printf("popcount=%d clz=%d rotl4=0x%08X\n", pop, clz, rol)
}
