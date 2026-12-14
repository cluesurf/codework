use fmt;

export fn sum_positive(items: []int) int = {
	let total = 0;
	for (let item .. items) {
		if (item < 0) {
			continue;
		};
		total += item;
	};
	return total;
};

export fn main() void = {
	const mixed: [5]int = [3, -1, 4, -2, 5];
	const negatives: [2]int = [-5, -1];
	assert(sum_positive(mixed[..]) == 12);
	assert(sum_positive(negatives[..]) == 0);
	fmt::printfln("{} {}", sum_positive(mixed[..]), sum_positive(negatives[..]))!;
};
