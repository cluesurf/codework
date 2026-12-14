def Bool : Type := data [
| true.
| false.
]

def cond (A : Type) (b : Bool) (t e : A) : A := match b [
| true. => t
| false. => e
]

notation 1 "if" b "then" t "else" e := cond _ b t e

def chosen : Nat := if true. then 10 else 20
