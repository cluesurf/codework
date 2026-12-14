use fmt;

// Link against libc: hare build -lc foreign-function-declarations.ha
@symbol("abs") fn c_abs(value: i32) i32;

export fn main() void = {
	const from_neg = c_abs(-42);
	const from_pos = c_abs(17);
	assert(from_neg == 42 && from_pos == 17);
	fmt::printfln("{} {}", from_neg, from_pos)!;
};
