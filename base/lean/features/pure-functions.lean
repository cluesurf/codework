-- Pure functions cannot perform `IO` or external mutation because their return type is `Int`, not `IO Int`.
def squareSum (a b : Int) : Int :=
  a * a + b * b

-- Calling `IO.println` inside `squareSum` is rejected statically as a type error (`IO Unit` vs `Int`).
theorem squareSumSample : squareSum 3 4 = 25 :=
  rfl
