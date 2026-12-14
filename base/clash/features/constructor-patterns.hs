module ConstructorPatterns where

import Clash.Prelude

data Shape
  = Circle Double
  | Rect Double Double

area :: Shape -> Double
area (Circle r) = pi * r * r
area (Rect w h) = w * h

samples :: (Double, Double)
samples = (area (Circle 3.0), area (Rect 4.0 5.0))
