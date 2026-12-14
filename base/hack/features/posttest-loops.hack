function count_digits(int $n): int {
  $value = $n < 0 ? -$n : $n;
  $digits = 0;
  do {
    $digits += 1;
    $value = (int)($value / 10);
  } while ($value > 0);
  return $digits;
}

<<__EntryPoint>>
function main(): void {
  echo count_digits(0) . "\n";
  echo count_digits(4096) . "\n";
}
