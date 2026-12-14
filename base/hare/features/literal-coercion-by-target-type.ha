use fmt;

// Hare separates untyped integer constants (iconst) from untyped float
// constants (fconst) and coerces each directly to its call-site target type.
def LIMIT = 10;
def SCALE = 10.0;

fn take_i32(x: i32) i32 = x;
fn take_i64(x: i64) i64 = x;
fn take_f32(y: f32) f32 = y;
fn take_f64(y: f64) f64 = y;

export fn main() void = {
	const a = take_i32(LIMIT);
	const b = take_i64(LIMIT);
	const c = take_f32(SCALE);
	const d = take_f64(SCALE);
	assert(a == 10 && b == 10 && c == 10.0 && d == 10.0);
	fmt::printfln("{} {} {} {}", a, b, c, d)!;
};
