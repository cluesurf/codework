module TaggedUnions

data Shape
  = Circle Double
  | Rect Double Double

area : Shape -> Double
area (Circle radius) = pi * radius * radius
area (Rect width height) = width * height

circleArea : Double
circleArea = area (Circle 2.0)

rectArea : Double
rectArea = area (Rect 3.0 4.0)
