class Counter {
  var value: int

  constructor(initial: int)
    ensures value == initial
  {
    value := initial;
  }
}

method Bump(counter: Counter, delta: int)
  modifies counter
  ensures counter.value == old(counter.value) + delta
{
  counter.value := counter.value + delta;
}

method Main() {
  var counter := new Counter(10);
  Bump(counter, 3);
  assert counter.value == 13;
  print counter.value, "\n";
}
