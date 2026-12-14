module ConstructorPatterns (Shape (..), area) where

data Shape
  = Circle Float
  | Rect Float Float
  deriving (Eq, Show)

area :: Shape -> Float
area (Circle r) = 3.141592653589793 * r * r
area (Rect w h) = w * h

main :: IO ()
main = do
  print (area (Rect 3.0 4.0))
  print (area (Circle 2.0))
