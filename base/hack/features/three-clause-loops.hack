function sum_powers_below(int $limit): int {
  $total = 0;
  for ($x = 1; $x < $limit; $x *= 2) {
    $total += $x;
  }
  return $total;
}

<<__EntryPoint>>
function main(): void {
  echo sum_powers_below(100) . "\n";
  echo sum_powers_below(10) . "\n";
}
