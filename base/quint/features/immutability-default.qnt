module immutability_default {
  pure val base: int = 10
  pure val next: int = base + 5

  // State mutation requires an explicit var updated via primed assignments in actions.
  var count: int

  action init = { count' = 0 }
  action increment = { count' = count + 1 }

  run immutabilityTest = {
    init
      .then(increment)
      .then(increment)
      .then(assert(base == 10 and next == 15 and count == 2))
  }
}
