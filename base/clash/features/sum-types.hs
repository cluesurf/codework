module SumTypes where

import Clash.Prelude

data Shape
  = Circle Double
  | Rectangle Double Double

area :: Shape -> Double
area (Circle radius)          = pi * radius * radius
area (Rectangle width height) = width * height

areas :: (Double, Double)
areas = (area (Circle 2.0), area (Rectangle 3.0 4.0))
