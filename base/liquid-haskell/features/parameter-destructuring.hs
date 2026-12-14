{-# LANGUAGE NamedFieldPuns #-}

module ParameterDestructuring (Point (..), manhattan) where

data Point = Point
  { x :: Int
  , y :: Int
  } deriving (Eq, Show)

{-@ manhattan :: Point -> Nat @-}
manhattan :: Point -> Int
manhattan Point { x, y } = abs x + abs y

main :: IO ()
main = do
  print (manhattan (Point (-3) 4))
  print (manhattan (Point 0 5))
