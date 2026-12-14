namespace json_parser {
  function parse(string $input): string {
    return $input !== '' ? 'json_ok' : 'json_empty';
  }
}

namespace toml_parser {
  function parse(string $input): string {
    return $input !== '' ? 'toml_ok' : 'toml_empty';
  }
}

namespace {
  use function json_parser\parse as parse_json;
  use function toml_parser\parse as parse_toml;

  <<__EntryPoint>>
  function main(): void {
    echo parse_json('{}') . "\n";
    echo parse_toml('a = 1') . "\n";
  }
}
