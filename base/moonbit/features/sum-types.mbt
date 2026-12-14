enum Shape {
  Circle(Double)
  Rectangle(Double, Double)
}

fn area(shape : Shape) -> Double {
  match shape {
    Circle(radius) => 3.141592653589793 * radius * radius
    Rectangle(width, height) => width * height
  }
}

fn main {
  println("\{area(Circle(2.0))} \{area(Rectangle(3.0, 4.0))}")
}
