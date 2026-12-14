use fmt;

export fn main() void = {
	const pioneer: (str, int) = ("Ada", 1843);
	const name = pioneer.0;
	const year = pioneer.1;
	assert(name == "Ada" && year == 1843);
	fmt::printfln("{} {}", name, year)!;
};
