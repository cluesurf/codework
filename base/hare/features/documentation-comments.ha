use fmt;

// Returns twice the given integer value.
//
// Parameters:
// - n: The integer to double.
//
// Returns n * 2.
export fn double(n: int) int = {
	return n * 2;
};

export fn main() void = {
	assert(double(6) == 12);
	fmt::println(double(6))!;
};
