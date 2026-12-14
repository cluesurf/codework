module Destructuring (Point (..), unpacked) where

data Point = Point Int Int
  deriving (Eq, Show)

unpacked :: (Int, Int, String, Int)
unpacked =
  let Point x y     = Point 3 4
      (name, score) = ("Ada", 42)
   in (x, y, name, score)

main :: IO ()
main = print unpacked
