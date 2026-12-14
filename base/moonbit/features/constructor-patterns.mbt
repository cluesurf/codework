enum Shape {
  Circle(Double)
  Rect(Double, Double)
}

fn area(shape : Shape) -> Double {
  match shape {
    Circle(r) => 3.141592653589793 * r * r
    Rect(w, h) => w * h
  }
}

fn main {
  println("\{area(Rect(3.0, 4.0))} \{area(Circle(2.0))}")
}
