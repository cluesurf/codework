enum Shape
  Circle(radius: Float)
  Rect(width: Float, height: Float)
end

def area(shape: Shape) -> Float
  case shape
  when Shape.Circle(radius)
    3.141592653589793 * radius * radius
  when Shape.Rect(width, height)
    width * height
  end
end
