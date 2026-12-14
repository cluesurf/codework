use json_parser = "json_parser"
use toml_parser = "toml_parser"

primitive ConfigLoader
  fun parse_json(source: String): String =>
    json_parser.Parser.parse(source)

  fun parse_toml(source: String): String =>
    toml_parser.Parser.parse(source)

actor Main
  new create(env: Env) =>
    env.out.print(ConfigLoader.parse_json("{}"))
    env.out.print(ConfigLoader.parse_toml("a = 1"))
