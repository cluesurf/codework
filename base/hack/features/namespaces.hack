namespace csv {
  use namespace HH\Lib\Str;

  function format(vec<string> $fields): string {
    return Str\join($fields, ',');
  }
}

namespace tsv {
  use namespace HH\Lib\Str;

  function format(vec<string> $fields): string {
    return Str\join($fields, "\t");
  }
}

namespace {
  <<__EntryPoint>>
  function main(): void {
    echo csv\format(vec['a', 'b']) . "\n";
    echo tsv\format(vec['a', 'b']) . "\n";
  }
}
