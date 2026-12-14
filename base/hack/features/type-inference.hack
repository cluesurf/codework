use namespace HH\Lib\{Math, Vec};

function sumDoubled(): int {
  $numbers = vec[1, 2, 3];
  $doubled = Vec\map($numbers, $n ==> $n * 2);
  $total = Math\sum($doubled);
  return $total;
}

<<__EntryPoint>>
function main(): void {
  echo sumDoubled() . "\n";
}
