pub type Shape {
  Circle(radius: Float)
  Rectangle(width: Float, height: Float)
}

pub fn area(shape: Shape) -> Float {
  case shape {
    Circle(radius) -> 3.141592653589793 *. radius *. radius
    Rectangle(width, height) -> width *. height
  }
}
