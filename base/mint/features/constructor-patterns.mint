type Shape {
  Circle(Number)
  Rect(Number, Number)
}

module Geometry {
  fun area (shape : Shape) : Number {
    case shape {
      Shape.Circle(r) => 3.141592653589793 * r * r
      Shape.Rect(w, h) => w * h
    }
  }
}
