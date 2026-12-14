pub type Shape {
  Circle(radius: Float)
  Rect(width: Float, height: Float)
}

pub fn area(shape: Shape) -> Float {
  case shape {
    Circle(radius) -> 3.141592653589793 *. radius *. radius
    Rect(width, height) -> width *. height
  }
}

pub fn demo() -> #(Float, Float) {
  #(area(Circle(2.0)), area(Rect(3.0, 4.0)))
}
