def safeDivides($divisor; $dividend):
  ($divisor != 0) and (($dividend % $divisor) == 0);

def probeSideEffect:
  error("probeSideEffect should not be evaluated");

{
  safeZero: safeDivides(0; 10),
  safeValid: safeDivides(2; 10),
  shortCircuitOr: (true or probeSideEffect)
}
