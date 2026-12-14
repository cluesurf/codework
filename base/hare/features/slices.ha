use fmt;

export fn sum(values: []int) int = {
	let total = 0;
	for (let value .. values) {
		total += value;
	};
	return total;
};

export fn main() void = {
	const items = [10, 20, 30, 40, 50];
	const total = sum(items[1..4]);
	assert(total == 90);
	fmt::println(total)!;
};
