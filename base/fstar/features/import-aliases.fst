module ImportAliases

module JP = JsonParser
module TP = TomlParser

let parse_json = JP.parse
let parse_toml = TP.parse

let parsed_pair : string & string =
  (parse_json "{}", parse_toml "a = 1")
