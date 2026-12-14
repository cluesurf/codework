def Sigma (A : Type) (B : A -> Type) : Type :=
  (n : A) ** B n

def filter_pos (n : Nat) (xs : Vec Int n) : (k : Nat) ** Vec Int k :=
  match xs with
  | nil => (0, nil)
  | cons m x rest =>
      let (k, ys) := filter_pos m rest
      if x > 0 then (suc k, cons k x ys) else (k, ys)
  end
