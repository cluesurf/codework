module SumTypes (Shape (..), area, sampleAreas) where

data Shape
  = Circle Double
  | Rectangle Double Double
  deriving (Eq, Show)

area :: Shape -> Double
area (Circle radius) = pi * radius * radius
area (Rectangle width height) = width * height

sampleAreas :: (Double, Double)
sampleAreas = (area (Circle 2.0), area (Rectangle 3.0 4.0))
