pub struct Floats {
  pub fn circle_area(radius :: f64) -> f64 {
    3.141592653589793 * radius * radius
  }

  pub fn main(_args :: [String]) -> u8 {
    area = circle_area(2.5)
    inf = 1.0 / 0.0
    nan = 0.0 / 0.0
    "#{area}, #{inf}, #{nan != nan}" |> IO.puts()
    0
  }
}
