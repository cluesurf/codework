use fmt;

export fn clamp(value: int, low: int, high: int) int = {
	if (value < low) {
		return low;
	};
	if (value > high) {
		return high;
	};
	return value;
};

export fn main() void = {
	assert(clamp(15, 0, 10) == 10);
	assert(clamp(-3, 0, 10) == 0);
	assert(clamp(7, 0, 10) == 7);
	fmt::printfln("{} {} {}", clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10))!;
};
