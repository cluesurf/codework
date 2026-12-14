use fmt;

// Returns twice the supplied integer input.
export fn double_value(n: int) int = {
	return n * 2; // multiply input by 2
};

export fn main() void = {
	assert(double_value(6) == 12);
	assert(double_value(-3) == -6);
	fmt::printfln("{} {}", double_value(6), double_value(-3))!;
};
