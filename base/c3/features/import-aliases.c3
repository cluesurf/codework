module json_parser;

fn String parse(String input) => input.len > 0 ? "json_ok" : "json_err";

module toml_parser;

fn String parse(String input) => input.len > 0 ? "toml_ok" : "toml_err";

module import_aliases_demo;

import std::io;
import json_parser;
import toml_parser;

alias parse_json = json_parser::parse;
alias parse_toml = toml_parser::parse;

fn void main()
{
	io::printfn("%s %s", parse_json("{}"), parse_toml("a = 1"));
}
