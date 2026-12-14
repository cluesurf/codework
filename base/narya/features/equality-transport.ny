def transportVec (n m : Nat) (eq : Id Nat n m) (v : Vec Int n) : Vec Int m :=
  match n, m [
  | zero., zero. => v
  | suc. n', suc. m' => match v [
    | cons. _ x xs => cons. _ x (transportVec n' m' eq xs)
    ]
  | zero., suc. _ => match eq []
  | suc. _, zero. => match eq []
  ]
