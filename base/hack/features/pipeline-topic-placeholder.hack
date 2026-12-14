function subtract(int $left, int $right): int {
  return $left - $right;
}

function remainingFrom(int $value): int {
  // $$ places the piped value directly into the second argument slot.
  return $value |> subtract(100, $$);
}

<<__EntryPoint>>
function main(): void {
  echo remainingFrom(10) . "\n";
  echo remainingFrom(35) . "\n";
}
