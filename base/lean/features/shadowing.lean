def shadowedDouble : Nat :=
  let value : String := "42"
  let value : Nat := value.toNat?.getD 0
  let value : Nat := value * 2
  value

def result : Nat :=
  shadowedDouble
