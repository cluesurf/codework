enum Shape
  Circle(r: Float)
  Rect(w: Float, h: Float)
end

cell area(shape: Shape) -> Float
  match shape
    Circle(r) -> return 3.14159265 * r * r
    Rect(w, h) -> return w * h
  end
end
