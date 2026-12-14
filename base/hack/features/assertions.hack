function positiveRatio(int $numerator, int $denominator): float {
  invariant($denominator > 0, 'denominator must be positive');
  return (float)$numerator / (float)$denominator;
}

<<__EntryPoint>>
function main(): void {
  echo (string)positiveRatio(10, 2) . "\n";
  try {
    positiveRatio(10, 0);
  } catch (HH\InvariantException $error) {
    echo 'assertion failed: ' . $error->getMessage() . "\n";
  }
}
