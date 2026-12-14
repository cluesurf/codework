pub fn classify_score(score: Int) -> String {
  case score {
    100 -> "perfect"
    n if n >= 80 && n <= 99 -> "strong"
    n if n >= 60 && n <= 79 -> "passing"
    _ -> "retry"
  }
}
