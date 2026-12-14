def safeDivides (divisor dividend : Int) : Bool :=
  divisor != 0 && dividend % divisor == 0

def testShortCircuit : Bool × Bool × Nat := Id.run do
  let mut probeCount : Nat := 0
  let probeSideEffect := do
    probeCount := probeCount + 1
    pure true
  let divOk := safeDivides 0 10
  let orOk := if true then true else (← probeSideEffect)
  return (divOk, orOk, probeCount)

#eval testShortCircuit -- (false, true, 0)
