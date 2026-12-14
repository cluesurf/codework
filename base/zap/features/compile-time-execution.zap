pub struct Comptime {
  fn factorial(0) -> i64 { 1 }
  fn factorial(n :: i64) -> i64 { n * factorial(n - 1) }

  @fact_six factorial(6)

  pub fn main(_args :: [String]) -> u8 {
    "#{@fact_six}" |> IO.puts()
    0
  }
}
