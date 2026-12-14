module SumTypes (Shape (..), area) where

data Shape
  = Circle Double
  | Rectangle Double Double

area :: Shape -> Double
area (Circle radius) = pi * radius * radius
area (Rectangle width height) = width * height
