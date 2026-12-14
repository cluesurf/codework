use fmt;

export fn middle_int(triple: (int, int, int)) int = {
	const (_, y, _) = triple;
	return y;
};

export fn middle_str(triple: (str, str, str)) str = {
	const (_, y, _) = triple;
	return y;
};

export fn main() void = {
	assert(middle_int((1, 42, 9)) == 42);
	assert(middle_str(("a", "b", "c")) == "b");
	fmt::printfln("{} {}", middle_int((1, 42, 9)), middle_str(("a", "b", "c")))!;
};
