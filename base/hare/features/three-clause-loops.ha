use fmt;

export fn sum_powers_below(limit: int) int = {
	let total = 0;
	for (let x = 1; x < limit; x *= 2) {
		total += x;
	};
	return total;
};

export fn main() void = {
	assert(sum_powers_below(100) == 127);
	assert(sum_powers_below(10) == 15);
	fmt::printfln("{} {}", sum_powers_below(100), sum_powers_below(10))!;
};
