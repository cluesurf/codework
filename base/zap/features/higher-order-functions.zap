pub struct HigherOrder {
  pub fn apply_twice(func :: fn(i64) -> i64, value :: i64) -> i64 {
    func.(func.(value))
  }

  pub fn main(_args :: [String]) -> u8 {
    result = apply_twice(fn (x :: i64) -> x + 3, 4)
    "#{result}" |> IO.puts()
    0
  }
}
