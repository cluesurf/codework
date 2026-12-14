module ConstructorPatterns (Shape (..), area, samples) where

data Shape
  = Circle Double
  | Rect Double Double
  deriving (Eq, Show)

area :: Shape -> Double
area (Circle r) = pi * r * r
area (Rect w h) = w * h

samples :: (Double, Double)
samples = (area (Rect 3.0 4.0), area (Circle 2.0))
