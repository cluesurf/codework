def multiply (a : Nat) (b : Nat) : Nat :=
  mul a b

def double : Nat -> Nat := multiply 2
def result : Nat := double 9 -- 18
