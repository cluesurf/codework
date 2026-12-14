{-# OPTIONS_GHC -Werror=incomplete-patterns #-}
module ExhaustivenessChecking (TrafficLight (..), nextLight) where

data TrafficLight = Red | Yellow | Green
  deriving (Eq, Show)

-- Omitting any variant fails compilation under -Werror=incomplete-patterns.
nextLight :: TrafficLight -> TrafficLight
nextLight Red = Green
nextLight Green = Yellow
nextLight Yellow = Red

main :: IO ()
main = do
  print (nextLight Red)
  print (nextLight Green)
  print (nextLight Yellow)
