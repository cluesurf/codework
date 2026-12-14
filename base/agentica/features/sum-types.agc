enum Shape
  Circle(radius: Float)
  Rectangle(width: Float, height: Float)
end

def area(shape: Shape) -> Float
  case shape
  when Shape.Circle(radius)
    3.141592653589793 * radius * radius
  when Shape.Rectangle(width, height)
    width * height
  end
end

def main() -> Void
  puts(area(Shape.Circle(radius: 2.0)))
  puts(area(Shape.Rectangle(width: 3.0, height: 4.0)))
end
