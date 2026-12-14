pub struct Billing {
  pub fn line_total(unit_price :: i64, quantity :: i64) -> i64 {
    unit_price * quantity
  }

  pub fn main(_args :: [String]) -> u8 {
    total = line_total(15, 3)
    "#{total}" |> IO.puts()
    0
  }
}
