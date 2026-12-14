use fmt;

export fn main() void = {
	const is_ready: bool = true;
	const has_error: bool = false;
	const ready_ok = is_ready && !has_error;
	const failed = !is_ready || has_error;
	// Integers cannot be used as booleans in Hare:
	// if (1) { void; }; // compile-time type error
	assert(ready_ok && !failed && !(false || (3 > 5)));
	fmt::printfln("{} {}", ready_ok, failed)!;
};
