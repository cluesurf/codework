use fmt;

fn find_city(code: str) (str | void) = {
	if (code == "BKY") {
		return "Berkeley";
	};
	return void;
};

export fn city_or_unknown(code: str) str = {
	match (find_city(code)) {
	case let city: str =>
		return city;
	case void =>
		return "unknown";
	};
};

export fn main() void = {
	assert(city_or_unknown("BKY") == "Berkeley");
	assert(city_or_unknown("ZZZ") == "unknown");
	fmt::printfln("{} {}", city_or_unknown("BKY"), city_or_unknown("ZZZ"))!;
};
