module Enums (TrafficLight(..), nextLight, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

data TrafficLight
  = Red
  | Yellow
  | Green

derive instance Eq TrafficLight

instance Show TrafficLight where
  show Red = "Red"
  show Yellow = "Yellow"
  show Green = "Green"

nextLight :: TrafficLight -> TrafficLight
nextLight Red = Green
nextLight Green = Yellow
nextLight Yellow = Red

main :: Effect Unit
main = do
  log (show (nextLight Red))
  log (show (nextLight Green))
  log (show (nextLight Yellow))
