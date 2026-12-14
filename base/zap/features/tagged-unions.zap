pub union Shape {
  Circle(f64)
  Rect(f64, f64)
}

pub struct Tagged {
  pub fn area(shape :: Shape) -> f64 {
    case shape {
      Shape.Circle(radius) -> 3.141592653589793 * radius * radius
      Shape.Rect(width, height) -> width * height
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{area(Shape.Rect(3.0, 4.0))}" |> IO.puts()
    0
  }
}
