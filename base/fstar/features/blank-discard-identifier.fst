module BlankDiscardIdentifier

let second_value (#a #b : Type) (pair : a & b) : b =
  let (_, second) = pair in
  second

let verify_second () : Lemma
  (second_value (10, 42) == 42 /\
   second_value ("skip", "keep") == "keep") = ()
