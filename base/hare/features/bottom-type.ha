use fmt;

fn fail(message: str) never = {
	abort(message);
};

export fn require_positive(n: int) int = {
	return if (n > 0) n else fail("expected a positive integer");
};

export fn main() void = {
	const value = require_positive(8);
	assert(value == 8);
	fmt::println(value)!;
};
