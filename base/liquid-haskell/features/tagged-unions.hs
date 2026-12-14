module TaggedUnions (Shape (..), area) where

data Shape
  = Circle Double
  | Rect Double Double
  deriving (Eq, Show)

area :: Shape -> Double
area (Circle radius)     = pi * radius * radius
area (Rect width height) = width * height

main :: IO ()
main = do
  print (area (Circle 2.0))
  print (area (Rect 3.0 4.0))
