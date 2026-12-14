use fmt;
use json_parser::{parse_json = parse};
use toml_parser::{parse_toml = parse};

export fn main() void = {
	const json_status = parse_json("{}");
	const toml_status = parse_toml("a = 1");
	assert(json_status == "json_ok" && toml_status == "toml_ok");
	fmt::printfln("{} {}", json_status, toml_status)!;
};
