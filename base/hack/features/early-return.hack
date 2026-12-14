function first_even(vec<int> $nums): int {
  foreach ($nums as $value) {
    if ($value % 2 === 0) {
      return $value;
    }
  }
  return -1;
}

<<__EntryPoint>>
function main(): void {
  echo first_even(vec[1, 3, 8, 10]) . "\n";
  echo first_even(vec[1, 3, 5]) . "\n";
}
