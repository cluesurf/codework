use namespace HH\Lib\{C, Str};

function fibonacci(): Generator<int, int, void> {
  $a = 0;
  $b = 1;
  while (true) {
    yield $a;
    list($a, $b) = tuple($b, $a + $b);
  }
}

function take(int $limit, Generator<int, int, void> $gen): vec<int> {
  $result = vec[];
  foreach ($gen as $value) {
    if (C\count($result) >= $limit) {
      break;
    }
    $result[] = $value;
  }
  return $result;
}

<<__EntryPoint>>
function main(): void {
  echo Str\join(take(6, fibonacci()), ', ') . "\n";
}
