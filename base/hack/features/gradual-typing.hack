function loadRaw(bool $flag): dynamic {
  return $flag ? 21 : 'bad';
}

function doubleCount(int $n): int {
  return $n * 2;
}

<<__EntryPoint>>
function main(): void {
  echo doubleCount(loadRaw(true)) . "\n";
  try {
    echo doubleCount(loadRaw(false)) . "\n";
  } catch (Throwable $error) {
    echo 'contract error: ' . \get_class($error) . "\n";
  }
}
