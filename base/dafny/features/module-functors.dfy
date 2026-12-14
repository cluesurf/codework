abstract module Step {
  const Delta: int
}

module StepFive refines Step {
  const Delta: int := 5
}

abstract module MakeCounter {
  import S : Step

  function Increment(value: int): int {
    value + S.Delta
  }
}

module CounterByFive refines MakeCounter {
  import S = StepFive
}

module App {
  import CounterByFive

  method Main() {
    var total := CounterByFive.Increment(10);
    assert total == 15;
    print total, "\n";
  }
}
