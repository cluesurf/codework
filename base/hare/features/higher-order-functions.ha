use fmt;

export fn apply_twice(op: *fn(int) int, value: int) int = {
	return op(op(value));
};

fn add_three(x: int) int = x + 3;
fn double_int(x: int) int = x * 2;

export fn main() void = {
	const first = apply_twice(&add_three, 4);
	const second = apply_twice(&double_int, 3);
	assert(first == 10 && second == 12);
	fmt::printfln("{} {}", first, second)!;
};
