function lineTotal(int $unitPrice, int $quantity): int {
  return $unitPrice * $quantity;
}

<<__EntryPoint>>
function main(): void {
  echo lineTotal(15, 3) . "\n";
}
