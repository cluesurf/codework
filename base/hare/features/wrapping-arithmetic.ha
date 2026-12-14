use fmt;

// Unsigned integer arithmetic in Hare wraps modulo 2^N by specification.
export fn wrapping_add(a: u8, b: u8) u8 = a + b;
export fn wrapping_sub(a: u8, b: u8) u8 = a - b;

export fn main() void = {
	const added = wrapping_add(250u8, 10u8);
	const subtracted = wrapping_sub(2u8, 5u8);
	assert(added == 4u8 && subtracted == 253u8);
	fmt::printfln("{} {}", added, subtracted)!;
};
