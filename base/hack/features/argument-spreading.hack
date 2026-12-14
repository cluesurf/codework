function sumThree(int $first, int $second, int $third): int {
  return $first + $second + $third;
}

<<__EntryPoint>>
function main(): void {
  $numbers = tuple(4, 5, 6);
  echo sumThree(...$numbers) . "\n";
  echo sumThree(...tuple(10, -3, 2)) . "\n";
}
