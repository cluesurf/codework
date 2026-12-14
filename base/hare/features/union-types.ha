use fmt;

export fn format_id(id: (int | str)) str = {
	match (id) {
	case let n: int =>
		return fmt::asprintf("#{}", n)!;
	case let name: str =>
		return fmt::asprintf("@{}", name)!;
	};
};

export fn main() void = {
	const numeric = format_id(42);
	defer free(numeric);
	const handle = format_id("ada");
	defer free(handle);
	assert(numeric == "#42" && handle == "@ada");
	fmt::printfln("{} {}", numeric, handle)!;
};
