// Value-typed vec prevents shared mutable aliasing across calls
function sum_slice(vec<int> $view): int {
  $total = 0;
  foreach ($view as $value) {
    $total += $value;
  }
  return $total;
}

<<__EntryPoint>>
function main(): void {
  $items = vec[2, 4, 6];
  $total = sum_slice($items);
  $items[] = 8;
  echo "sum={$total} len=" . C\count($items) . "\n";
}
