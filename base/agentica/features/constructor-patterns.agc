enum Shape
  Circle(r: Float)
  Rect(w: Float, h: Float)
end

def area(shape: Shape) -> Float
  case shape
  when Shape.Circle(r)
    3.141592653589793 * r * r
  when Shape.Rect(w, h)
    w * h
  end
end
