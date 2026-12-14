def squareSum (a : Nat) (b : Nat) : Nat :=
  add (mul a a) (mul b b)

-- Pure by construction: no console I/O or mutable globals exist in Narya
def check : Id Nat (squareSum 3 4) 25 := refl 25
