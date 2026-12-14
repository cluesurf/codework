module Counter {
  export CounterSig
    provides T, Zero, Inc, Value

  type T = int

  function Zero(): (c: T)
    ensures Value(c) == 0
  {
    0
  }

  function Inc(c: T): (next: T)
    ensures Value(next) == Value(c) + 1
  {
    c + 1
  }

  function Value(c: T): int {
    c
  }

  function Reset(c: T): T {
    0
  }
}

module App {
  import C = Counter`CounterSig

  method Main() {
    var v := C.Value(C.Inc(C.Zero()));
    assert v == 1;
    // C.Reset(C.Zero()) is rejected because Reset is omitted from CounterSig.
    print v, "\n";
  }
}
