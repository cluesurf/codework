import "json_parser" as parse_json;
import "toml_parser" as parse_toml;

let from_json = parse_json::parse("{\"port\": 8080}");
let from_toml = parse_toml::parse("port = 8080");

print(from_json);
print(from_toml);
