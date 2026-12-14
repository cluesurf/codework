module ConstructorPatterns (Shape (..), area) where

data Shape
  = Circle Double
  | Rect Double Double

area :: Shape -> Double
area (Circle radius) = pi * radius * radius
area (Rect width height) = width * height

main :: IO ()
main = do
  print (area (Rect 3 4))
  print (area (Circle 2))
