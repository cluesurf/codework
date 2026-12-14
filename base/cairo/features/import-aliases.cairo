mod json_parser {
    pub fn parse(_input: @ByteArray) -> ByteArray {
        "json_ok"
    }
}

mod toml_parser {
    pub fn parse(_input: @ByteArray) -> ByteArray {
        "toml_ok"
    }
}

use json_parser::parse as parse_json;
use toml_parser::parse as parse_toml;

fn main() {
    assert_eq!(parse_json(@"{}"), "json_ok");
    assert_eq!(parse_toml(@"a = 1"), "toml_ok");
}
