module LayoutInsertion (rectArea, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

rectArea :: Int
rectArea =
  let
    width = 4
    height = 5
  in
    width * height

main :: Effect Unit
main = logShow rectArea
