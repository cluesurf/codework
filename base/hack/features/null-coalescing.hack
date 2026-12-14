function resolveTimeout(?int $timeout): int {
  return $timeout ?? 30;
}

<<__EntryPoint>>
function main(): void {
  echo resolveTimeout(null) . "\n";
  echo resolveTimeout(0) . "\n";
  echo resolveTimeout(10) . "\n";
}
