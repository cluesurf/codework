import json_parser.{parse as parse_json}
import toml_parser.{parse as parse_toml}

pub fn parse_both() -> #(String, String) {
  let json_result = parse_json("{}")
  let toml_result = parse_toml("a = 1")
  #(json_result, toml_result)
}
