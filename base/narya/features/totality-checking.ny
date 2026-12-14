def length (A : Type) (xs : List A) : Nat := match xs [
| nil. => zero.
| cons. _ rest => suc. (length A rest)
]

def count : Nat := length Nat (cons. 1 (cons. 2 (cons. 3 nil.))) -- 3
