module [parse_both]

import JsonParser as Json
import TomlParser as Toml

parse_json : Str -> Str
parse_json = Json.parse

parse_toml : Str -> Str
parse_toml = Toml.parse

parse_both : Str, Str -> (Str, Str)
parse_both = |json_text, toml_text|
    (parse_json(json_text), parse_toml(toml_text))
