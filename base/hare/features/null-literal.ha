use fmt;

export fn display_name(nickname: nullable *str) str = {
	match (nickname) {
	case null =>
		return "guest";
	case let name: *str =>
		return *name;
	};
};

export fn main() void = {
	let nickname: nullable *str = null;
	assert(display_name(nickname) == "guest");
	let ada = "Ada";
	nickname = &ada;
	assert(display_name(nickname) == "Ada");
	fmt::printfln("{} {}", display_name(null), display_name(nickname))!;
};
