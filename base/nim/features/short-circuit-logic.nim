var probeCount = 0

proc probeSideEffect(): bool =
  inc probeCount
  true

proc safeDivides(divisor, dividend: int): bool =
  divisor != 0 and (dividend mod divisor == 0)

echo safeDivides(0, 10)
echo true or probeSideEffect()
echo probeCount
