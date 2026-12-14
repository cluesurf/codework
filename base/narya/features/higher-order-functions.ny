def applyTwice (fn : Nat -> Nat) (value : Nat) : Nat :=
  fn (fn value)

def result : Nat := applyTwice (x |-> add x 3) 4 -- 10
