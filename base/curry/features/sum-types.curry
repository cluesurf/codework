module SumTypes (Shape (..), area) where

data Shape
  = Circle Float
  | Rectangle Float Float
  deriving (Eq, Show)

area :: Shape -> Float
area (Circle radius)          = 3.141592653589793 * radius * radius
area (Rectangle width height) = width * height

main :: IO ()
main = do
  print (area (Circle 2.0))
  print (area (Rectangle 3.0 4.0))
