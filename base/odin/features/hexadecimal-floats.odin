package main

import "core:fmt"

main :: proc() {
	// Odin uses 0h exact IEEE-754 bit-pattern hex floats (0x1.8p-1 = 0.75, 0x1.0p4 = 16.0).
	exact_half_plus: f64 = 0h3fe8_0000_0000_0000
	sixteen: f64 = 0h4030_0000_0000_0000
	fmt.println(exact_half_plus == 0.75, exact_half_plus, sixteen)
}
