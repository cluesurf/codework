use fmt;
use strconv;

export type invalid_port = !void;
export type privileged_port = !void;
export type port_error = (invalid_port | privileged_port);

fn parse_port(raw: str) (u16 | invalid_port) = {
	match (strconv::stou16(raw)) {
	case let port: u16 =>
		return port;
	case =>
		return invalid_port;
	};
};

fn check_privileged(port: u16) (u16 | privileged_port) = {
	if (port < 1024) {
		return privileged_port;
	};
	return port;
};

export fn open_port(raw: str) (u16 | port_error) = {
	const port = parse_port(raw)?;
	return check_privileged(port)?;
};

export fn main() void = {
	assert(open_port("8080")! == 8080);
	assert(open_port("80") is privileged_port);
	fmt::println(open_port("8080")!)!;
};
