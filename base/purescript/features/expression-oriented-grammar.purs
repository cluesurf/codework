module ExpressionOrientedGrammar (parity, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

parity :: Int -> String
parity n =
  let
    label = if mod n 2 == 0 then "even" else "odd"
  in
    label

main :: Effect Unit
main = do
  log (parity 4)
  log (parity 7)
