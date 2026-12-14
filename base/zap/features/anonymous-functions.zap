pub struct Closures {
  pub fn make_adder(step :: i64) -> fn(i64) -> i64 {
    fn (x :: i64) -> x + step
  }

  pub fn main(_args :: [String]) -> u8 {
    add_five = make_adder(5)
    "#{add_five.(7)}" |> IO.puts()
    0
  }
}
