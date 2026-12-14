; && and || short-circuit before evaluating the right operand
probeCount = 0

procedure(probeSideEffect()
  probeCount = probeCount + 1
  t
)

procedure(safeDivides(divisor dividend)
  divisor != 0 && mod(dividend divisor) == 0
)

printf("div=%L or=%L probes=%d\n"
  safeDivides(0 10) (t || probeSideEffect()) probeCount)
