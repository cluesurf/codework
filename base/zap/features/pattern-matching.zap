pub struct Grading {
  pub fn classify_score(score :: i64) -> String {
    case score {
      100 -> "perfect"
      s when s >= 80 and s <= 99 -> "strong"
      s when s >= 60 and s <= 79 -> "passing"
      _ -> "retry"
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    results = [100, 88, 65, 42] |> List.map(&classify_score/1)
    "#{results}" |> IO.puts()
    0
  }
}
