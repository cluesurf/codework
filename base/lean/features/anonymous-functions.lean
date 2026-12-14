def makeAdder (step : Nat) : Nat → Nat :=
  fun value => value + step

def result : Nat :=
  makeAdder 5 7
