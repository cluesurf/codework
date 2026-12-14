enum Shape
  Circle(radius: Float)
  Rect(width: Float, height: Float)
end

cell area(shape: Shape) -> Float
  match shape
    Circle(radius) -> return 3.14159265 * radius * radius
    Rect(width, height) -> return width * height
  end
end
