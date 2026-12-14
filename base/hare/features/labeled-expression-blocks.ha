use fmt;
use strconv;

export fn resolve_port(raw: str) u16 = {
	const port: u16 = :cfg {
		if (len(raw) == 0) {
			yield :cfg, 8080;
		};
		const parsed = strconv::stou16(raw)!;
		yield :cfg, parsed;
	};
	return port;
};

export fn main() void = {
	assert(resolve_port("") == 8080);
	assert(resolve_port("9000") == 9000);
	fmt::printfln("{} {}", resolve_port(""), resolve_port("9000"))!;
};
