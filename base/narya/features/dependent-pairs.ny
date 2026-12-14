def Sigma (A : Type) (B : A -> Type) : Type := sig (
  fst : A,
  snd : B fst
)

def filter_pos (n : Nat) (xs : Vec Int n) : Sigma Nat (k |-> Vec Int k) := match xs [
| nil. => ( fst := zero., snd := nil. )
| cons. _ x rest =>
  let res := filter_pos _ rest in
  match isPos x [
  | true. => ( fst := suc. (res .fst), snd := cons. _ x (res .snd) )
  | false. => res
  ]
]
