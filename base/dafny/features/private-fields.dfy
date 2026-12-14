module CounterModule {
  export
    provides SecretCounter, SecretCounter.Next, SecretCounter.Count, NewCounter

  class SecretCounter {
    var count: int

    constructor() ensures count == 0 { count := 0; }

    ghost function Count(): int reads this { count }

    method Next() returns (value: int)
      modifies this
      ensures value == old(Count()) + 1 && Count() == value
    {
      count := count + 1;
      value := count;
    }
  }

  method NewCounter() returns (c: SecretCounter)
    ensures fresh(c) && c.Count() == 0
  {
    c := new SecretCounter();
  }
}

module Client {
  import CounterModule

  method Main() {
    var counter := CounterModule.NewCounter();
    var first := counter.Next();
    var second := counter.Next();
    assert first == 1 && second == 2;
    // Direct access to counter.count is rejected outside CounterModule.
    print first, ", ", second, "\n";
  }
}
