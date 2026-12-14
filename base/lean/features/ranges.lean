def sumEvenRange (start stop : Nat) : Nat := Id.run do
  let mut total := 0
  for n in [start : stop + 1 : 2] do
    total := total + n
  return total

def total : Nat :=
  sumEvenRange 2 10

#guard total == 30
