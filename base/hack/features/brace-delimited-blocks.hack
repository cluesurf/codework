function clamp(int $value, int $low, int $high): int {
  if ($value < $low) {
    return $low;
  }
  if ($value > $high) {
    return $high;
  }
  return $value;
}

<<__EntryPoint>>
function main(): void {
  echo clamp(15, 0, 10) . "\n";
  echo clamp(-3, 0, 10) . "\n";
  echo clamp(7, 0, 10) . "\n";
}
