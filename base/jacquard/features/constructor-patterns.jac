type Shape =
  | Circle(Float)
  | Rect(Float, Float)

area : (Shape) ->{} Float
area(shape) = match shape {
  | Circle(r) -> 3.141592653589793 * r * r
  | Rect(w, h) -> w * h
}
