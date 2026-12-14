function applyTwice((function(int): int) $fn, int $value): int {
  return $fn($fn($value));
}

<<__EntryPoint>>
function main(): void {
  echo applyTwice($x ==> $x + 3, 4) . "\n";
  echo applyTwice($x ==> $x * 2, 3) . "\n";
}
