def applyToTen (f : Nat -> Nat) : Nat := f 10

-- Expected type Nat -> Nat checks unannotated x; result synthesizes Nat
def result := applyToTen (x |-> add x 1) -- 11
