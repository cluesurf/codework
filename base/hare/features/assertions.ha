use fmt;

export fn positive_ratio(numerator: int, denominator: int) int = {
	assert(denominator > 0, "denominator must be positive");
	return numerator / denominator;
};

export fn main() void = {
	const quotient = positive_ratio(10, 2);
	assert(quotient == 5);
	fmt::println(quotient)!;
	// positive_ratio(10, 0); // aborts with assertion failure
};
