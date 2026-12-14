use fmt;
use strconv;

export type invalid_port = !void;
export type out_of_range = !void;

export fn parse_port(text: str) (u16 | invalid_port | out_of_range) = {
	const port = match (strconv::stou16(text)) {
	case let value: u16 =>
		yield value;
	case =>
		return invalid_port;
	};
	if (port == 0) {
		return out_of_range;
	};
	return port;
};

export fn main() void = {
	assert(parse_port("8080")! == 8080);
	assert(parse_port("0") is out_of_range);
	fmt::println(parse_port("8080")!)!;
};
