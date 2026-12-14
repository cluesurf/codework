use fmt;

export fn summarize() int = {
	const count = 42;
	const scores = [1.5, 2.5];
	return count + (len(scores): int);
};

export fn main() void = {
	assert(summarize() == 44);
	fmt::println(summarize())!;
};
