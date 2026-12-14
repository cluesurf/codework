function addOne(int $value): int {
  return $value + 1;
}

function square(int $value): int {
  return $value * $value;
}

function applyAll(vec<(function(int): int)> $operations, int $start): int {
  $current = $start;
  foreach ($operations as $operation) {
    $current = $operation($current);
  }
  return $current;
}

<<__EntryPoint>>
function main(): void {
  $steps = vec[addOne<>, square<>];
  echo applyAll($steps, 3) . "\n";
}
