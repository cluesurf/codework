module Destructuring (Point (..), summary) where

data Point = Point Int Int

summary :: String
summary =
  let Point x y = Point 3 4
      (name, score) = ("Ada", 42 :: Int)
   in name ++ ": " ++ show (x + y + score)
