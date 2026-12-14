def Vec (A : Type) : Nat -> Type := data [
| nil. : Vec A zero.
| cons. (n : Nat) (x : A) (xs : Vec A n) : Vec A (suc. n)
]

def head (A : Type) (n : Nat) (v : Vec A (suc. n)) : A := match v [
| cons. _ x _ => x
]

def sample : Vec Nat (suc. (suc. zero.)) := cons. _ 10 (cons. _ 20 nil.)
def first : Nat := head Nat _ sample -- 10; head Nat zero. nil. is rejected
