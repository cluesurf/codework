{-# OPTIONS_GHC -Werror=incomplete-patterns #-}
{-@ LIQUID "--totality" @-}

module ExhaustivenessChecking (TrafficLight (..), nextLight) where

data TrafficLight = Red | Yellow | Green
  deriving (Eq, Show)

nextLight :: TrafficLight -> TrafficLight
nextLight light =
  case light of
    Red    -> Green
    Green  -> Yellow
    Yellow -> Red

main :: IO ()
main = do
  print (nextLight Red)
  print (nextLight Green)
  print (nextLight Yellow)
