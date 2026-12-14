module TaggedUnions (Shape (..), area, sampleAreas) where

data Shape
  = Circle { radius :: Double }
  | Rect { width :: Double, height :: Double }
  deriving (Eq, Show)

area :: Shape -> Double
area shape =
  case shape of
    Circle r -> pi * r * r
    Rect w h -> w * h

sampleAreas :: (Double, Double)
sampleAreas = (area (Circle 2.0), area (Rect 3.0 4.0))
