use fmt;

const ADA: str = "ada";

export fn find_nick(id: int) nullable *const str = {
	if (id == 1) {
		return &ADA;
	};
	return null;
};

export fn nick_length(id: int) size = {
	match (find_nick(id)) {
	case null =>
		return 0;
	case let nick: *const str =>
		return len(*nick);
	};
};

export fn main() void = {
	assert(nick_length(1) == 3 && nick_length(9) == 0);
	fmt::printfln("{} {}", nick_length(1), nick_length(9))!;
};
