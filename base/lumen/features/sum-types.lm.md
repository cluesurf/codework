enum Shape
  Circle(radius: Float)
  Rectangle(width: Float, height: Float)
end

cell area(shape: Shape) -> Float
  match shape
    Circle(r) -> return 3.14159265 * r * r
    Rectangle(w, h) -> return w * h
  end
end

cell main() -> (Float, Float)
  return (area(Circle(2.0)), area(Rectangle(3.0, 4.0)))
end
