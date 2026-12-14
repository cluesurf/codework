package main

import "core:fmt"
import "core:simd"

add_four_f32 :: proc(a, b: [4]f32) -> [4]f32 {
	// Lowers directly to target vector add instructions (NEON fadd.4s / SSE addps).
	va := simd.from_array(a)
	vb := simd.from_array(b)
	return simd.to_array(simd.add(va, vb))
}

main :: proc() {
	result := add_four_f32({1.0, 2.0, 3.0, 4.0}, {10.0, 20.0, 30.0, 40.0})
	fmt.println(result)
}
