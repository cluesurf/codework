// moon.pkg aliases two packages that both export `parse`:
// import {
//   "example/json_parser" @json_parser,
//   "example/toml_parser" @toml_parser,
// }
// using @json_parser { parse as parse_json }
// using @toml_parser { parse as parse_toml }
fn parse_json(input : String) -> String {
  if input == "{}" { "json_ok" } else { "json_err" }
}

fn parse_toml(input : String) -> String {
  if input == "a = 1" { "toml_ok" } else { "toml_err" }
}

fn main {
  println("\{parse_json("{}")} \{parse_toml("a = 1")}")
}
