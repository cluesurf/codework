def sumList (xs : List Nat) : Nat := match xs [
| nil. => 0
| cons. x rest => add x (sumList rest)
]

-- Persistent immutable values prevent dangling pointers and data races
def base : List Nat := cons. 1 (cons. 2 (cons. 3 nil.))
def total : Nat := sumList base
def extended : List Nat := cons. 4 base
