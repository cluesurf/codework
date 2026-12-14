module Backtracking (Color (..), color, allowed, allowedColor) where

data Color = Red | Green | Blue
  deriving (Eq, Show)

color :: Color
color = Red ? Green ? Blue

allowed :: Color -> Bool
allowed Blue = True

-- Fails on Red and Green and backtracks to Blue.
allowedColor :: Color
allowedColor | allowed c = c
  where c = color

main :: IO ()
main = print allowedColor
