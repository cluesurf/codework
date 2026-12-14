module json_parser {
  proc parse(src: string): string {
    return "json_ok";
  }
}

module toml_parser {
  proc parse(src: string): string {
    return "toml_ok";
  }
}

module Main {
  import json_parser.{parse as parse_json};
  import toml_parser.{parse as parse_toml};

  proc main() {
    assert(parse_json("{}") == "json_ok");
    assert(parse_toml("a = 1") == "toml_ok");
    writeln(parse_json("{}"), " ", parse_toml("a = 1"));
  }
}
