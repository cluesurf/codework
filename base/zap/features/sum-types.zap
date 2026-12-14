pub union Shape {
  Circle(f64)
  Rectangle(f64, f64)
}

pub struct Geometry {
  pub fn area(shape :: Shape) -> f64 {
    case shape {
      Shape.Circle(radius) -> 3.141592653589793 * radius * radius
      Shape.Rectangle(width, height) -> width * height
    }
  }

  pub fn main(_args :: [String]) -> u8 {
    "#{area(Shape.Circle(2.0))}, #{area(Shape.Rectangle(3.0, 4.0))}" |> IO.puts()
    0
  }
}
