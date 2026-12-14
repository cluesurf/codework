type DivZeroError = object of CatchableError

proc divideSafe(a, b: int): int {.raises: [DivZeroError].} =
  if b == 0:
    raise newException(DivZeroError, "division by zero")
  a div b

proc addExact(a, b: int): int {.raises: [], noSideEffect.} =
  a + b

echo divideSafe(10, 2)
echo addExact(3, 4)
