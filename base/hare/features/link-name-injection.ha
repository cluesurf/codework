use fmt;

// Redirects this bodyless stub directly to an external linker symbol
// with zero wrapper code.
@symbol("clock_monotonic_ns") fn wall_clock_nano() i64;

export fn main() void = {
	const timestamp = wall_clock_nano();
	assert(timestamp > 0);
	fmt::println(timestamp)!;
};
