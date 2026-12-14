final class SecretCounter {
  private int $count = 0;

  public function next(): int {
    $this->count += 1;
    return $this->count;
  }
}

<<__EntryPoint>>
function main(): void {
  $counter = new SecretCounter();
  echo $counter->next() . "\n";
  echo $counter->next() . "\n";
  // Accessing $counter->count outside SecretCounter is a compile-time error.
}
