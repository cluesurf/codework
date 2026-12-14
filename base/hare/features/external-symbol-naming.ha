use fmt;

// Exposes unmangled binary symbol "math_sum_v1" in the compiled object file.
export @symbol("math_sum_v1") fn compute_total(a: i32, b: i32) i32 = {
	return a + b;
};

export fn main() void = {
	const total = compute_total(11, 9);
	assert(total == 20);
	fmt::println(total)!;
};
