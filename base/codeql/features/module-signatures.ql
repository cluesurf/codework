signature module CounterSig {
  class T;
  T zero();
  bindingset[c]
  T inc(T c);
  bindingset[c]
  int value(T c);
}

module Counter implements CounterSig {
  class T = int;
  T zero() { result = 0 }
  bindingset[c]
  T inc(T c) { result = c + 1 }
  bindingset[c]
  int value(T c) { result = c }
  private int reset() { result = 0 }
}

select Counter::value(Counter::inc(Counter::zero()))
