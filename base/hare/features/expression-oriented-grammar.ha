use fmt;

export fn parity(n: int) str = {
	const label = if (n % 2 == 0) "even" else "odd";
	return label;
};

export fn main() void = {
	assert(parity(4) == "even");
	assert(parity(7) == "odd");
	fmt::printfln("{} {}", parity(4), parity(7))!;
};
