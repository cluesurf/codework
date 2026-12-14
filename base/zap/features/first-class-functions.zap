pub struct FirstClass {
  pub fn add_one(x :: i64) -> i64 { x + 1 }
  pub fn square(x :: i64) -> i64 { x * x }

  pub fn main(_args :: [String]) -> u8 {
    ops = [&add_one/1, &square/1]
    result = List.fold(ops, 3, fn (op, acc) -> op.(acc))
    "#{result}" |> IO.puts()
    0
  }
}
