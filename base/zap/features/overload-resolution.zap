pub struct Formatter {
  pub fn describe(value :: i64) -> String {
    "int: #{value}"
  }

  pub fn describe(value :: String) -> String {
    "text: #{value}"
  }

  pub fn describe(first :: i64, second :: i64) -> String {
    "pair: #{first + second}"
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{describe(7)} | #{describe("ok")} | #{describe(3, 4)}" |> IO.puts()
    0
  }
}
