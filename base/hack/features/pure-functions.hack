function squareSum(int $a, int $b)[]: int {
  // Console I/O or static mutation inside [] is rejected statically.
  return ($a * $a) + ($b * $b);
}

<<__EntryPoint>>
function main(): void {
  echo squareSum(3, 4) . "\n";
}
