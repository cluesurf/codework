function fail(string $message): nothing {
  throw new RuntimeException($message);
}

function requirePositive(int $n): int {
  return $n > 0 ? $n : fail('expected a positive integer');
}

<<__EntryPoint>>
function main(): void {
  echo requirePositive(8) . "\n";
}
