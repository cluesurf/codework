def safeDivides (divisor dividend : Int) : Bool :=
  divisor != 0 && dividend % divisor == 0

def probeDemo : Bool × Nat :=
  let action : StateM Nat Bool := do
    let probeSideEffect : StateM Nat Bool := do
      modify (· + 1)
      return true
    if true then
      return true
    else
      probeSideEffect
  action.run 0

def zeroGuard : Bool := safeDivides 0 10
def shortCircuitResult : Bool × Nat := probeDemo
