{-# OPTIONS_GHC -Werror=incomplete-patterns #-}
module ExhaustivenessChecking where

import Clash.Prelude

data TrafficLight = Red | Yellow | Green
  deriving (Eq, Show)

nextLight :: TrafficLight -> TrafficLight
nextLight Red    = Green
nextLight Green  = Yellow
nextLight Yellow = Red

cycleResult :: TrafficLight
cycleResult = nextLight Red
