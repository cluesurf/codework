final class IndexProbe {
  public int $callCounter = 0;

  public function nextIndex(): int {
    $this->callCounter += 1;
    return 1;
  }
}

function bumpSlot(inout vec<int> $counts, (function(): int) $getIndex): void {
  $counts[$getIndex()] += 5;
}

<<__EntryPoint>>
function main(): void {
  $counts = vec[10, 20];
  $probe = new IndexProbe();
  bumpSlot(inout $counts, () ==> $probe->nextIndex());
  echo "{$counts[0]}, {$counts[1]} (calls={$probe->callCounter})\n";
}
