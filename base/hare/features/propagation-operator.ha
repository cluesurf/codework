use fmt;
use strconv;

export type invalid_port = !void;

fn parse_port(raw: str) (u16 | invalid_port) = {
	match (strconv::stou16(raw)) {
	case let port: u16 =>
		return port;
	case =>
		return invalid_port;
	};
};

export fn sum_ports(first_raw: str, second_raw: str) (u16 | invalid_port) = {
	const first = parse_port(first_raw)?;
	const second = parse_port(second_raw)?;
	return first + second;
};

export fn main() void = {
	assert(sum_ports("8000", "80")! == 8080);
	assert(sum_ports("bad", "80") is invalid_port);
	fmt::println(sum_ports("8000", "80")!)!;
};
