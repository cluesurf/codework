module TaggedUnions where

import Clash.Prelude

data Shape
  = Circle { radius :: Double }
  | Rect   { width :: Double, height :: Double }

area :: Shape -> Double
area shape =
  case shape of
    Circle r -> pi * r * r
    Rect w h -> w * h

results :: (Double, Double)
results = (area (Circle 2.0), area (Rect 3.0 4.0))
