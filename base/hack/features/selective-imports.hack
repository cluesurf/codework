namespace stats {
  function min(int $left, int $right): int {
    return $left < $right ? $left : $right;
  }

  function max(int $left, int $right): int {
    return $left > $right ? $left : $right;
  }

  function abs(int $value): int {
    return $value < 0 ? -$value : $value;
  }
}

namespace app {
  use function stats\{max, min};

  <<__EntryPoint>>
  function main(): void {
    echo min(3, 7) . "\n";
    echo max(3, 7) . "\n";
    // Calling stats\abs without importing it as abs leaves abs unbound here.
  }
}
