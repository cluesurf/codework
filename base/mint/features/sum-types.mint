type Shape {
  Circle(Number)
  Rectangle(Number, Number)
}

module Shapes {
  fun area (shape : Shape) : Number {
    case shape {
      Shape.Circle(radius) => 3.141592653589793 * radius * radius
      Shape.Rectangle(width, height) => width * height
    }
  }
}
