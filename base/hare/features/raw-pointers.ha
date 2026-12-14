use fmt;

export fn main() void = {
	let count: int = 10;
	const ptr: *int = &count;
	*ptr = 25;
	assert(count == 25);
	fmt::println(count)!;
};
