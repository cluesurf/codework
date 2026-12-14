pub struct Bounds {
  pub fn clamp(value :: i64, low :: i64, high :: i64) -> i64 {
    if value < low {
      low
    } else if value > high {
      high
    } else {
      value
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{clamp(15, 0, 10)}" |> IO.puts()
    0
  }
}
