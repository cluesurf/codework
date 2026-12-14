function makeAdder(int $step): (function(int): int) {
  return (int $value): int ==> $value + $step;
}

<<__EntryPoint>>
function main(): void {
  $addFive = makeAdder(5);
  echo $addFive(7) . "\n";
  echo makeAdder(10)(3) . "\n";
}
