package main

import "core:fmt"

main :: proc() {
	color := [4]f32{1.0, 0.5, 0.25, 1.0}
	swapped: [3]f32 = color.bgr
	color.x, color.y = 0.0, 1.0
	fmt.println("swapped:", swapped, "updated:", color)
}
