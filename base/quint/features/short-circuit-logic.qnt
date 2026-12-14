module short_circuit_logic {
  pure def safeDivides(divisor: int, dividend: int): bool =
    divisor != 0 and (dividend % divisor == 0)

  var probeCount: int

  action init = { probeCount' = 0 }

  action probeSideEffect = {
    probeCount' = probeCount + 1
  }

  action keepUnchanged = {
    probeCount' = probeCount
  }

  run shortCircuitTest = {
    init
      .then(if (true) keepUnchanged else probeSideEffect)
      .then(assert(not(safeDivides(0, 10)) and safeDivides(2, 10) and probeCount == 0))
  }
}
