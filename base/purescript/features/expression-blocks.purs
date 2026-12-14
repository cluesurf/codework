module ExpressionBlocks (area, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

area :: Int
area =
  let
    width = 6
    height = 7
  in
    width * height

-- width and height are out of scope here.
main :: Effect Unit
main = logShow area
