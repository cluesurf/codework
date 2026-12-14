module stats {
  proc min(a: int, b: int): int {
    return if a < b then a else b;
  }

  proc max(a: int, b: int): int {
    return if a > b then a else b;
  }

  proc abs(x: int): int {
    return if x < 0 then -x else x;
  }
}

module Main {
  import stats.{min, max};

  proc main() {
    assert(min(3, 7) == 3 && max(3, 7) == 7);
    // stats.abs is omitted by selective import; `stats` is also unbound here:
    // stats.abs(-3); // compile-time unresolved symbol error
    writeln(min(3, 7), " ", max(3, 7));
  }
}
