module PatternMatching

let classify_score (score : int) : string =
  match score with
  | 100 -> "perfect"
  | s when s >= 80 && s <= 99 -> "strong"
  | s when s >= 60 && s <= 79 -> "passing"
  | _ -> "retry"

let verify_scores () : Lemma
  (classify_score 100 == "perfect" /\
   classify_score 88 == "strong" /\
   classify_score 65 == "passing" /\
   classify_score 42 == "retry") = ()
