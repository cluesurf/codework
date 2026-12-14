use fmt;

export type float_bits = union {
	f: f32,
	bits: u32,
};

export fn main() void = {
	const value = float_bits { f = 1.0f32 };
	assert(size(float_bits) == 4);
	assert(value.bits == 0x3F800000u32);
	fmt::printfln("0x{:X} size={}", value.bits, size(float_bits))!;
};
