use fmt;

export fn main() void = {
	const binary = 0b101010;
	const octal = 0o52;
	const hexadecimal = 0x2A;
	assert(binary == 42 && octal == 42 && hexadecimal == 42);
	fmt::printfln("{} {} {}", binary, octal, hexadecimal)!;
};
