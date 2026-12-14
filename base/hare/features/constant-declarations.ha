use fmt;

def MAX_RETRIES: int = 3;

export fn total_attempts(extra: int) int = {
	return MAX_RETRIES + extra;
};

export fn main() void = {
	assert(total_attempts(2) == 5);
	fmt::println(total_attempts(2))!;
};
