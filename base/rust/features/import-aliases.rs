mod json_parser {
    pub fn parse(_input: &str) -> &'static str { "json_ok" }
}

mod toml_parser {
    pub fn parse(_input: &str) -> &'static str { "toml_ok" }
}

use json_parser::parse as parse_json;
use toml_parser::parse as parse_toml;

fn main() {
    println!("{} {}", parse_json("{}"), parse_toml("a = 1"));
}
