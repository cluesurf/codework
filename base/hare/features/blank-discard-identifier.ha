use fmt;

export fn second_int(pair: (int, int)) int = {
	const (_, second) = pair;
	return second;
};

export fn second_str(pair: (str, str)) str = {
	const (_, second) = pair;
	return second;
};

export fn main() void = {
	assert(second_int((10, 42)) == 42);
	assert(second_str(("skip", "keep")) == "keep");
	fmt::printfln("{} {}", second_int((10, 42)), second_str(("skip", "keep")))!;
};
