enum Shape {
  Circle(Double)
  Rect(Double, Double)
}

fn area(shape : Shape) -> Double {
  match shape {
    Circle(radius) => 3.141592653589793 * radius * radius
    Rect(width, height) => width * height
  }
}

fn main {
  println("\{area(Circle(2.0))} \{area(Rect(3.0, 4.0))}")
}
