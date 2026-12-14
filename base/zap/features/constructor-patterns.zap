pub union Shape {
  Circle(f64)
  Rect(f64, f64)
}

pub struct Patterns {
  pub fn area(shape :: Shape) -> f64 {
    case shape {
      Shape.Circle(r) -> 3.141592653589793 * r * r
      Shape.Rect(w, h) -> w * h
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{area(Shape.Circle(2.0))}" |> IO.puts()
    0
  }
}
