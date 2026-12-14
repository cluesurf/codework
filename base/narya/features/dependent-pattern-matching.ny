def Vec (A : Type) : Nat -> Type := data [
| nil. : Vec A zero.
| cons. (k : Nat) (x : A) (xs : Vec A k) : Vec A (suc. k)
]

-- The nil. branch is statically impossible for index (suc. k)
def safe_head (A : Type) (k : Nat) (v : Vec A (suc. k)) : A := match v [
| cons. _ x _ => x
]
