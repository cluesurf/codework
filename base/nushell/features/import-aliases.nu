module json_parser {
  export def parse [text: string]: nothing -> string {
    if ($text | str starts-with "{") { "json_ok" } else { "invalid" }
  }
}

module toml_parser {
  export def parse [text: string]: nothing -> string {
    if ($text | str contains "=") { "toml_ok" } else { "invalid" }
  }
}

use json_parser
use toml_parser
alias parse_json = json_parser parse
alias parse_toml = toml_parser parse

print (parse_json "{}")
print (parse_toml "a = 1")
