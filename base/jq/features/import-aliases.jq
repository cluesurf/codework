import "json_parser" as parse_json;
import "toml_parser" as parse_toml;

{
  json: ("{\"ok\":true}" | parse_json::parse),
  toml: ("ok = true" | parse_toml::parse)
}
