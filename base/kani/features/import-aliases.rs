mod json_parser {
    pub fn parse(_input: &str) -> &'static str {
        "json_ok"
    }
}

mod toml_parser {
    pub fn parse(_input: &str) -> &'static str {
        "toml_ok"
    }
}

use json_parser::parse as parse_json;
use toml_parser::parse as parse_toml;

#[kani::proof]
fn verify_import_aliases() {
    assert_eq!(parse_json("{}"), "json_ok");
    assert_eq!(parse_toml("a = 1"), "toml_ok");
}
