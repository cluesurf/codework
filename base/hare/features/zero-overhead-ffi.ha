use fmt;

// Link against libm: hare build -lm zero-overhead-ffi.ha
// Emits a direct machine call to C hypot() with native floating-point registers.
@symbol("hypot") fn c_hypot(x: f64, y: f64) f64;

export fn main() void = {
	const first = c_hypot(3.0, 4.0);
	const second = c_hypot(5.0, 12.0);
	assert(first == 5.0 && second == 13.0);
	fmt::printfln("{} {}", first, second)!;
};
