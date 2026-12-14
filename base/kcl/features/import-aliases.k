# Given sibling modules `json_parser.k` and `toml_parser.k` each defining `parse`:
import .json_parser as jsonParser
import .toml_parser as tomlParser

parseJson = jsonParser.parse
parseToml = tomlParser.parse

assert parseJson("{}") == "json_ok"
assert parseToml("a = 1") == "toml_ok"
