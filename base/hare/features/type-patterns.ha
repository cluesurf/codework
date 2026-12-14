use fmt;

export type any_value = (int | str | bool);

export fn describe_any(obj: any_value) size = {
	match (obj) {
	case let n: int =>
		return (n * 2): size;
	case let s: str =>
		return len(s);
	case =>
		return 0;
	};
};

export fn main() void = {
	assert(describe_any(21) == 42);
	assert(describe_any("hello") == 5);
	assert(describe_any(true) == 0);
	fmt::printfln("{} {} {}",
		describe_any(21), describe_any("hello"), describe_any(true))!;
};
