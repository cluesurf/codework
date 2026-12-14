// Multiply an integer input by two and return the result.
function doubleValue(int $n): int {
  return 2 * $n; // doubles the supplied value
}

<<__EntryPoint>>
function main(): void {
  echo doubleValue(6) . "\n";
  echo doubleValue(-3) . "\n";
}
