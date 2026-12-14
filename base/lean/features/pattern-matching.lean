def classifyScore (score : Nat) : String :=
  match score with
  | 100 => "perfect"
  | n =>
    if n >= 80 then "strong"
    else if n >= 60 then "passing"
    else "retry"
