def makeAdder (step : Nat) : Nat -> Nat :=
  x |-> add x step

def addFive : Nat -> Nat := makeAdder 5
def result : Nat := addFive 7 -- 12
