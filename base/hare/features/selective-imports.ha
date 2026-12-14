use fmt;
use stats::{min, max};

export fn main() void = {
	assert(min(3, 7) == 3 && max(3, 7) == 7);
	fmt::printfln("{} {}", min(3, 7), max(3, 7))!;
	// abs(-3); // compile-time error: abs was not imported from stats
};
