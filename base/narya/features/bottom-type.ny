def Empty : Type := data []

def fail (A : Type) (e : Empty) : A := match e []

def requirePositive (n : Nat) (nonZero : Id Nat n zero. -> Empty) : Nat := match n [
| zero. => fail Nat (nonZero (refl zero.))
| suc. k => suc. k
]
