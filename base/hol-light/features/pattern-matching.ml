(* Structural matching with guards classifies scores exhaustively. *)
let classify_score = function
  | 100 -> "perfect"
  | score when score >= 80 && score <= 99 -> "strong"
  | score when score >= 60 && score <= 79 -> "passing"
  | _ -> "retry";;

let () =
  assert (classify_score 100 = "perfect");
  assert (classify_score 88 = "strong");
  assert (classify_score 65 = "passing");
  assert (classify_score 42 = "retry");;
