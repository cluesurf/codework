function sumAll(int ...$values): int {
  $total = 0;
  foreach ($values as $value) {
    $total += $value;
  }
  return $total;
}

<<__EntryPoint>>
function main(): void {
  echo sumAll(1, 2, 3, 4) . "\n";
  echo sumAll() . "\n";
}
