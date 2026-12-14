module JsonParser {
  function Parse(raw: string): string {
    "json_ok"
  }
}

module TomlParser {
  function Parse(raw: string): string {
    "toml_ok"
  }
}

module App {
  import Json = JsonParser
  import Toml = TomlParser

  method Main() {
    var a := Json.Parse("{}");
    var b := Toml.Parse("a = 1");
    assert a == "json_ok" && b == "toml_ok";
    print a, ", ", b, "\n";
  }
}
