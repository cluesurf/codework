const int MAX_RETRIES = 3;

function totalAttempts(int $extra): int {
  return MAX_RETRIES + $extra;
}

<<__EntryPoint>>
function main(): void {
  echo totalAttempts(2) . "\n";
}
