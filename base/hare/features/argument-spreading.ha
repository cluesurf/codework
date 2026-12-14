use fmt;

export fn sum_three(values: int...) int = {
	assert(len(values) == 3);
	return values[0] + values[1] + values[2];
};

export fn main() void = {
	const numbers: [3]int = [4, 5, 6];
	const other: [3]int = [10, -3, 2];
	assert(sum_three(numbers...) == 15);
	assert(sum_three(other...) == 9);
	fmt::printfln("{} {}", sum_three(numbers...), sum_three(other...))!;
};
