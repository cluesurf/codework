def base : Nat := 10

def addBase (x : Nat) : Nat := add x base

def caller : Nat :=
  let base : Nat := 100 in
  addBase 5 -- resolves to 15 using lexical base = 10
