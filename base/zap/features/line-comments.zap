pub struct Comments {
  # Multiply an integer by two.
  pub fn double_value(n :: i64) -> i64 {
    n * 2 # double the input
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{double_value(21)}" |> IO.puts()
    0
  }
}
