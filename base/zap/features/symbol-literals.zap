pub struct Symbols {
  pub fn main(_args :: [String]) -> u8 {
    left = :ready
    right = :ready
    other = :paused
    "#{left == right}, #{left != other}" |> IO.puts()
    0
  }
}
