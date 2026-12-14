module PatternGuards

let compare_pair (pair : int & int) : string =
  match pair with
  | (x, y) when x = y -> "equal"
  | (x, y) when x > y -> "greater"
  | _ -> "less"

let verify_guards () : Lemma
  (compare_pair (3, 3) == "equal" /\
   compare_pair (5, 2) == "greater" /\
   compare_pair (1, 4) == "less") = ()
