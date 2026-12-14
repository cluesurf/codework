package main

import "core:fmt"
import json_pkg "json_parser"
import toml_pkg "toml_parser"

parse_json :: json_pkg.parse
parse_toml :: toml_pkg.parse

main :: proc() {
	fmt.println(parse_json("{}"))
	fmt.println(parse_toml("a = 1"))
}
