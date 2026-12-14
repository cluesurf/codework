def List (A : Type) : Type := data [
| nil.
| cons. (x : A) (xs : List A)
]

def addOne (x : Nat) : Nat := add x 1
def square (x : Nat) : Nat := mul x x

def applyAll (fs : List (Nat -> Nat)) (x : Nat) : Nat := match fs [
| nil. => x
| cons. f rest => applyAll rest (f x)
]

def ops : List (Nat -> Nat) := cons. addOne (cons. square nil.)
def result : Nat := applyAll ops 3 -- 3 -> 4 -> 16
