use vstd::prelude::*;

mod json_parser {
    use vstd::prelude::*;

    verus! {

    pub fn parse(_input: &str) -> (status: &'static str)
        ensures
            status == "json_ok",
    {
        "json_ok"
    }

    } // verus!
}

mod toml_parser {
    use vstd::prelude::*;

    verus! {

    pub fn parse(_input: &str) -> (status: &'static str)
        ensures
            status == "toml_ok",
    {
        "toml_ok"
    }

    } // verus!
}

use json_parser::parse as parse_json;
use toml_parser::parse as parse_toml;

fn main() {
    assert_eq!(parse_json("{}"), "json_ok");
    assert_eq!(parse_toml("a = 1"), "toml_ok");
}
