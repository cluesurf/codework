module StaticTyping (lineTotal, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

lineTotal :: Int -> Int -> Int
lineTotal unitPrice quantity = unitPrice * quantity

main :: Effect Unit
main = logShow (lineTotal 15 3)
