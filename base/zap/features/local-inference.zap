pub struct LocalInference {
  pub fn summarize() -> i64 {
    count = 42
    scores = [1.5, 2.5]
    count + List.length(scores)
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{summarize()}" |> IO.puts()
    0
  }
}
