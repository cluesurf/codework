pub type Shape {
  Circle(radius: Float)
  Rect(width: Float, height: Float)
}

pub fn area(shape: Shape) -> Float {
  case shape {
    Circle(radius: r) -> 3.141592653589793 *. r *. r
    Rect(width: w, height: h) -> w *. h
  }
}

pub fn demo() -> #(Float, Float) {
  #(area(Rect(3.0, 4.0)), area(Circle(2.0)))
}
