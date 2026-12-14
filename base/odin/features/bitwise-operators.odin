package main

import "core:fmt"

main :: proc() {
	mask_a: u8 = 0b1100
	mask_b: u8 = 0b1010
	bit_and := mask_a & mask_b
	bit_or := mask_a | mask_b
	bit_xor := mask_a ~ mask_b
	bit_not := (~mask_a) & 0b1111
	fmt.println(bit_and, bit_or, bit_xor, bit_not)
}
