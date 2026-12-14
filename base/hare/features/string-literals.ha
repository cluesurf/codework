use fmt;

export fn main() void = {
	const greeting = "Hello, \"world\"\n";
	assert(len(greeting) == 15);
	fmt::print(greeting)!;
};
