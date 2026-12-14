function halvings(int $n): int {
  $steps = 0;
  while ($n > 1) {
    $n = (int)($n / 2);
    $steps += 1;
  }
  return $steps;
}

<<__EntryPoint>>
function main(): void {
  echo halvings(16) . "\n";
  echo halvings(1) . "\n";
}
