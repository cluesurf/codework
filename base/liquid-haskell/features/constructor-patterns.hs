module ConstructorPatterns (Shape (..), area) where

data Shape
  = Circle Double
  | Rect Double Double
  deriving (Eq, Show)

area :: Shape -> Double
area shape =
  case shape of
    Circle r -> pi * r * r
    Rect w h -> w * h

main :: IO ()
main = do
  print (area (Rect 3.0 4.0))
  print (area (Circle 2.0))
