library "constructor_patterns";

choice Shape {
  Circle(f64),
  Rect(f64, f64),
}

fn Area(shape: Shape) -> f64 {
  match (shape) {
    case .Circle(radius: f64) => {
      return 3.141592653589793 * radius * radius;
    }
    case .Rect(width: f64, height: f64) => {
      return width * height;
    }
  }
}

fn VerifyConstructorPatterns() -> (f64, f64) {
  return (Area(Shape.Rect(3.0, 4.0)), Area(Shape.Circle(2.0)));
}
