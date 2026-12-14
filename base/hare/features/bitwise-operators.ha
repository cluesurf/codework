use fmt;

export fn main() void = {
	const mask_a: u8 = 0b1100;
	const mask_b: u8 = 0b1010;
	const and_bits = mask_a & mask_b;
	const or_bits = mask_a | mask_b;
	const xor_bits = mask_a ^ mask_b;
	const not_bits = (~mask_a) & 0b1111u8;
	assert(and_bits == 8 && or_bits == 14 && xor_bits == 6 && not_bits == 3);
	fmt::printfln("{} {} {} {}", and_bits, or_bits, xor_bits, not_bits)!;
};
