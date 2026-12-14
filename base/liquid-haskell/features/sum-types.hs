module SumTypes (Shape (..), area) where

data Shape
  = Circle Double
  | Rectangle Double Double
  deriving (Eq, Show)

area :: Shape -> Double
area (Circle radius)          = pi * radius * radius
area (Rectangle width height) = width * height

main :: IO ()
main = do
  print (area (Circle 2.0))
  print (area (Rectangle 3.0 4.0))
