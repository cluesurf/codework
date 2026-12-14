pub struct Parity {
  pub fn parity_label(n :: i64) -> String {
    label = if n % 2 == 0 { "even" } else { "odd" }
    label
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{parity_label(4)}, #{parity_label(7)}" |> IO.puts()
    0
  }
}
