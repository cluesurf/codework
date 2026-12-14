use fmt;

export fn halvings(n: int) int = {
	let steps = 0;
	for (n > 1) {
		n /= 2;
		steps += 1;
	};
	return steps;
};

export fn main() void = {
	assert(halvings(16) == 4);
	assert(halvings(1) == 0);
	fmt::printfln("{} {}", halvings(16), halvings(1))!;
};
