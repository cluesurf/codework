module TaggedUnions (Shape (..), area) where

data Shape
  = Circle Float
  | Rect Float Float
  deriving (Eq, Show)

area :: Shape -> Float
area shape =
  case shape of
    Circle radius     -> 3.141592653589793 * radius * radius
    Rect width height -> width * height

main :: IO ()
main = do
  print (area (Circle 2.0))
  print (area (Rect 3.0 4.0))
