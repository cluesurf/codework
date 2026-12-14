module ConstructorPatterns

data Shape
  = Circle Double
  | Rect Double Double

area : Shape -> Double
area (Circle r) = pi * r * r
area (Rect w h) = w * h

rectSample : Double
rectSample = area (Rect 3.0 4.0)

circleSample : Double
circleSample = area (Circle 2.0)
