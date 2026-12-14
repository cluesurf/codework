def classify_score (score: i64) : []u8 =
  match (score == 100, score >= 80 && score <= 99, score >= 60 && score <= 79)
  case (true, _, _) -> "perfect"
  case (_, true, _) -> "strong"
  case (_, _, true) -> "passing"
  case _ -> "retry"

entry main : ([]u8, []u8, []u8, []u8) =
  (classify_score 100, classify_score 88, classify_score 65, classify_score 42)
