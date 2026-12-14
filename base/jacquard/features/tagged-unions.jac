type Shape =
  | Circle(Float)
  | Rect(Float, Float)

area : (Shape) ->{} Float
area(shape) = match shape {
  | Circle(radius) -> 3.141592653589793 * radius * radius
  | Rect(width, height) -> width * height
}
