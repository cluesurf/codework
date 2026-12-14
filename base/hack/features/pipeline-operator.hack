use namespace HH\Lib\{Str, Vec};

function normalizeName(string $raw): string {
  return $raw
    |> Str\trim($$)
    |> Str\split($$, ' ')
    |> Vec\map($$, $word ==> Str\capitalize($word))
    |> Str\join($$, ' ');
}

<<__EntryPoint>>
function main(): void {
  $formatted = ' ada lovelace ' |> normalizeName($$);
  echo $formatted . "\n";
}
