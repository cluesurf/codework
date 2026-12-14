use fmt;

fn add_one(x: int) int = x + 1;
fn square(x: int) int = x * x;

export fn apply_all(operations: []*fn(int) int, start: int) int = {
	let current = start;
	for (let op .. operations) {
		current = op(current);
	};
	return current;
};

export fn main() void = {
	const operations: [2]*fn(int) int = [&add_one, &square];
	const result = apply_all(operations[..], 3);
	assert(result == 16);
	fmt::println(result)!;
};
