use fmt;

export fn main() void = {
	const numbers = [1, 2, 3];
	let total = 0;
	for (let value .. numbers) {
		const doubled = value * 2;
		total += doubled;
	};
	assert(total == 12);
	fmt::println(total)!;
};
