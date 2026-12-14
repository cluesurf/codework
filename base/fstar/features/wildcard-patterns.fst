module WildcardPatterns

let middle (#a #b #c : Type) (triple : a & b & c) : b =
  match triple with
  | (_, y, _) -> y

let verify_middle () : Lemma
  (middle (1, 42, 9) == 42 /\
   middle ("a", "b", "c") == "b") = ()
