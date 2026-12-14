signature module StepSig {
  int delta();
}

module MakeCounter<StepSig S> {
  bindingset[v]
  int increment(int v) { result = v + S::delta() }
}

module StepFive implements StepSig {
  int delta() { result = 5 }
}

module CounterFive = MakeCounter<StepFive>;

select CounterFive::increment(10)
