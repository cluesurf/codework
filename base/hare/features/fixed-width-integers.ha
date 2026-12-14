use fmt;

export fn main() void = {
	const small: i8 = 127;
	const port: u16 = 65535;
	const counter: i64 = 1000000000000;
	assert(size(i8) == 1 && size(u16) == 2 && size(i64) == 8);
	fmt::printfln("{} ({}B), {} ({}B), {} ({}B)",
		small, size(i8), port, size(u16), counter, size(i64))!;
};
