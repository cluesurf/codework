module main

// Modules json_parser and toml_parser each export pub fn parse(input string) string.
import json_parser as json_mod
import toml_parser as toml_mod

fn main() {
	parse_json := json_mod.parse
	parse_toml := toml_mod.parse
	println(parse_json('{}'))
	println(parse_toml('a = 1'))
}
