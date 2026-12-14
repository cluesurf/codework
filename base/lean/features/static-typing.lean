def lineTotal (unitPrice quantity : Nat) : Nat :=
  unitPrice * quantity

def total : Nat :=
  lineTotal 15 3
