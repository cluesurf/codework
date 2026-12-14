use namespace HH\Lib\Str;

function total_chars(vec<string> $words): int {
  $total = 0;
  foreach ($words as $word) {
    $total += Str\length($word);
  }
  return $total;
}

<<__EntryPoint>>
function main(): void {
  echo total_chars(vec['ant', 'bear', 'cat']) . "\n";
  echo total_chars(vec[]) . "\n";
}
