module MakeCounter {
  const STEP: int

  pure def increment(value: int): int = value + STEP
}

module module_functors {
  import MakeCounter(STEP = 5) as CounterByFive

  run functorTest = assert(CounterByFive::increment(10) == 15)
}
