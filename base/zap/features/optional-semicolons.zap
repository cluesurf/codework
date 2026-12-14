pub struct Semicolons {
  pub fn sum_pair(a :: i64, b :: i64) -> i64 {
    left = a + 1
    right = b + 1
    left + right
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{sum_pair(4, 5)}" |> IO.puts()
    0
  }
}
