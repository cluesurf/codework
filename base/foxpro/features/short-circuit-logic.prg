PRIVATE probeCount
probeCount = 0
? safeDivides(0, 10)        && .F.
? .T. OR probeSideEffect()  && .T.
? probeCount                && 0

FUNCTION safeDivides(divisor, dividend)
  RETURN (divisor != 0) AND (dividend % divisor = 0)
ENDFUNC

FUNCTION probeSideEffect()
  probeCount = probeCount + 1
  RETURN .T.
ENDFUNC
