def lineTotal (unitPrice : Nat) (quantity : Nat) : Nat :=
  mul unitPrice quantity

def invoice : Nat := lineTotal 15 3 -- 45
-- lineTotal "15" 3 fails static type checking before evaluation
