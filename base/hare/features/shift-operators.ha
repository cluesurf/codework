use fmt;

export fn main() void = {
	const left: i32 = 3 << 2;
	const arith_right: i32 = -16 >> 2;
	const unsigned_bits: u32 = (-16i32): u32;
	const logic_right: u32 = unsigned_bits >> 2;
	assert(left == 12 && arith_right == -4 && logic_right == 1073741820);
	fmt::printfln("{} {} {}", left, arith_right, logic_right)!;
};
