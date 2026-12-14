use fmt;

export fn sum_all(values: int...) int = {
	let total = 0;
	for (let value .. values) {
		total += value;
	};
	return total;
};

export fn main() void = {
	assert(sum_all(1, 2, 3, 4) == 10);
	assert(sum_all() == 0);
	fmt::printfln("{} {}", sum_all(1, 2, 3, 4), sum_all())!;
};
