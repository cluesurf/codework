module effect_annotations {
  type DivOutcome = Ok(int) | RaisesDivZero

  var lastOutcome: DivOutcome

  // Pure mode rejects reading or mutating any state var.
  pure def addExact(a: int, b: int): int = a + b

  // Action mode explicitly declares state updates and error outcomes.
  action divideSafe(a: int, b: int) = {
    lastOutcome' = if (b == 0) RaisesDivZero else Ok(a / b)
  }

  run effectTest = {
    divideSafe(10, 2)
      .then(assert(lastOutcome == Ok(5) and addExact(3, 4) == 7))
  }
}
