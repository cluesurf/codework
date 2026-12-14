module UnreachableExpressions

let abs_int (n : int) : nat =
  if n < 0 then -n else n

let parity_label (n : int) : string =
  match abs_int n % 2 with
  | 0 -> "even"
  | 1 -> "odd"
  | _ -> false_elim ()

let verify_parity_label () : Lemma
  (parity_label 4 == "even" /\ parity_label 7 == "odd") = ()
