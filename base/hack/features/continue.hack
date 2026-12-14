function sum_positive(vec<int> $items): int {
  $total = 0;
  foreach ($items as $item) {
    if ($item < 0) {
      continue;
    }
    $total += $item;
  }
  return $total;
}

<<__EntryPoint>>
function main(): void {
  echo sum_positive(vec[3, -1, 4, -2, 5]) . "\n";
  echo sum_positive(vec[-5, -1]) . "\n";
}
