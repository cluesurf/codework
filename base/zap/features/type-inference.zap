pub struct Inference {
  pub fn sum_doubled() -> i64 {
    numbers = [1, 2, 3]
    doubled = List.map(numbers, fn (x) -> x * 2)
    List.fold(doubled, 0, fn (x, acc) -> acc + x)
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{sum_doubled()}" |> IO.puts()
    0
  }
}
