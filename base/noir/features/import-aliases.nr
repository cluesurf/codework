mod json_parser {
    pub fn parse(_input: str<2>) -> str<7> {
        "json_ok"
    }
}

mod toml_parser {
    pub fn parse(_input: str<5>) -> str<7> {
        "toml_ok"
    }
}

use json_parser::parse as parse_json;
use toml_parser::parse as parse_toml;

#[test]
fn test_import_aliases() {
    assert_eq(parse_json("{}"), "json_ok");
    assert_eq(parse_toml("a = 1"), "toml_ok");
}
