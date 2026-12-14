use fmt;

export fn main() void = {
	const area = {
		const width = 6;
		const height = 7;
		yield width * height;
	};
	// width and height are out of scope here.
	assert(area == 42);
	fmt::println(area)!;
};
