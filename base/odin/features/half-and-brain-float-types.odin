package main

import "core:fmt"

main :: proc() {
	left: f16 = 1.5
	right: f16 = 2.25
	sum := left + right
	quantized: f16 = 1000.5
	fmt.println("size:", size_of(f16), "sum:", sum, "quantized:", quantized)
}
