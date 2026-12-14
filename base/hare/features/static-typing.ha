use fmt;

export fn line_total(unit_price: int, quantity: int) int = {
	return unit_price * quantity;
};

export fn main() void = {
	const total = line_total(15, 3);
	// line_total("15", 3); // compile-time type error
	assert(total == 45);
	fmt::println(total)!;
};
