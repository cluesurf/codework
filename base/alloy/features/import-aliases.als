module multiParser

open json_parser as parse_json
open toml_parser as parse_toml

pred parseBoth[raw: String] {
  some parse_json/parse[raw]
  some parse_toml/parse[raw]
}

run parseBoth for 3
