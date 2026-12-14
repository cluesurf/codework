module StaticTyping

open FStar.Mul

let line_total (unit_price : int) (quantity : int) : int =
  unit_price * quantity

// Passing a non-integer such as `line_total "15" 3` is rejected before execution.

let verify_total () : Lemma (line_total 15 3 == 45) = ()
