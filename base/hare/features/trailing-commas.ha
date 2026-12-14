use fmt;

export fn join_two(
	first: str,
	second: str,
) str = {
	return fmt::asprintf("{}-{}", first, second)!;
};

export fn main() void = {
	const colors: [_]str = [
		"red",
		"green",
		"blue",
	];
	const joined = join_two("red", "blue",);
	defer free(joined);
	assert(len(colors) == 3 && joined == "red-blue");
	fmt::printfln("{} {}", len(colors), joined)!;
};
