module Test

open Code

let two : unary = Succ (Succ Zero)
let three : unary = Succ (Succ (Succ Zero))

let verify_identity () : Lemma (add_unary three Zero == three) =
  add_zero_right three

let verify_commutativity () : Lemma (add_unary two three == add_unary three two) =
  add_commutativity two three
