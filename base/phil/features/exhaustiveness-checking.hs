{-# OPTIONS_GHC -Werror=incomplete-patterns #-}

module ExhaustivenessChecking (TrafficLight (..), nextLight, cycleLights) where

data TrafficLight
  = Red
  | Yellow
  | Green
  deriving (Eq, Show)

nextLight :: TrafficLight -> TrafficLight
nextLight Red = Green
nextLight Green = Yellow
nextLight Yellow = Red

cycleLights :: [TrafficLight]
cycleLights = [nextLight Red, nextLight Green, nextLight Yellow]
