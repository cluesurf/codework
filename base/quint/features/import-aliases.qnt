module json_parser {
  pure def parse(raw: str): str = if (raw == "{}") "json_ok" else "json_err"
}

module toml_parser {
  pure def parse(raw: str): str = if (raw == "a = 1") "toml_ok" else "toml_err"
}

module import_aliases {
  import json_parser as json
  import toml_parser as toml

  pure val parse_json = json::parse("{}")
  pure val parse_toml = toml::parse("a = 1")

  run aliasTest = assert(parse_json == "json_ok" and parse_toml == "toml_ok")
}
