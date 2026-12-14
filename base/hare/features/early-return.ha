use fmt;

export fn first_even(numbers: []int) int = {
	for (let n .. numbers) {
		if (n % 2 == 0) {
			return n;
		};
	};
	return -1;
};

export fn main() void = {
	const with_even: [4]int = [1, 3, 8, 10];
	const all_odd: [3]int = [1, 3, 5];
	assert(first_even(with_even[..]) == 8);
	assert(first_even(all_odd[..]) == -1);
	fmt::printfln("{} {}", first_even(with_even[..]), first_even(all_odd[..]))!;
};
