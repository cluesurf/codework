/**
 * Doubles an integer value.
 *
 * @param int $n The integer to double.
 * @return int Twice the supplied integer.
 */
function double(int $n): int {
  return $n * 2;
}

<<__EntryPoint>>
function main(): void {
  echo double(6) . "\n";
}
