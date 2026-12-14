module Enums (TrafficLight (..), nextLight) where

data TrafficLight = Red | Yellow | Green
  deriving (Eq, Show, Enum, Bounded)

nextLight :: TrafficLight -> TrafficLight
nextLight Red    = Green
nextLight Green  = Yellow
nextLight Yellow = Red

main :: IO ()
main = do
  print (nextLight Red)
  print (nextLight Green)
  print (nextLight Yellow)
