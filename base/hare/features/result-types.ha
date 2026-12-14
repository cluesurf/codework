use fmt;
use strconv;

export type port_error = !str;

export fn parse_port(text: str) (u16 | port_error) = {
	const port = match (strconv::stou16(text)) {
	case let value: u16 =>
		yield value;
	case =>
		return "invalid port": port_error;
	};
	if (port == 0) {
		return "out of range": port_error;
	};
	return port;
};

export fn main() void = {
	assert(parse_port("8080")! == 8080);
	match (parse_port("0")) {
	case let err: port_error =>
		assert((err: str) == "out of range");
	case u16 =>
		abort("expected out of range error");
	};
	match (parse_port("abc")) {
	case let err: port_error =>
		assert((err: str) == "invalid port");
	case u16 =>
		abort("expected invalid port error");
	};
	fmt::println(parse_port("8080")!)!;
};
