async function countUp(int $limit): AsyncIterator<int> {
  for ($step = 1; $step <= $limit; $step++) {
    await \HH\Asio\later();
    yield $step;
  }
}

async function sumAsyncStream(int $limit): Awaitable<int> {
  $total = 0;
  foreach (countUp($limit) await as $value) {
    $total += $value;
  }
  return $total;
}

<<__EntryPoint>>
async function main(): Awaitable<void> {
  $sumThree = await sumAsyncStream(3);
  $sumZero = await sumAsyncStream(0);
  echo $sumThree . "\n";
  echo $sumZero . "\n";
}
