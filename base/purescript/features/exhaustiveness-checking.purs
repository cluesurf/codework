module ExhaustivenessChecking (TrafficLight(..), nextLight, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

data TrafficLight
  = Red
  | Yellow
  | Green

instance Show TrafficLight where
  show Red = "Red"
  show Yellow = "Yellow"
  show Green = "Green"

-- Omitting any constructor causes a compile-time Partial constraint error.
nextLight :: TrafficLight -> TrafficLight
nextLight light = case light of
  Red -> Green
  Green -> Yellow
  Yellow -> Red

main :: Effect Unit
main = do
  log (show (nextLight Red))
  log (show (nextLight Green))
  log (show (nextLight Yellow))
