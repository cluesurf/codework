total def length (A : Type) (xs : List A) : Nat :=
  match xs with
  | [] => 0
  | _ :: tail => suc (length A tail)
  end

#eval length Int [1, 2, 3]
