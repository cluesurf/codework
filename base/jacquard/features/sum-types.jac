type Shape =
  | Circle(Float)
  | Rectangle(Float, Float)

area : (Shape) ->{} Float
area(shape) = match shape {
  | Circle(radius) -> 3.141592653589793 * radius * radius
  | Rectangle(width, height) -> width * height
}

c = area(Circle(2.0))
r = area(Rectangle(3.0, 4.0))
