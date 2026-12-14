module CallByValue (addTenLocally, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

addTenLocally :: Int -> Int
addTenLocally amount =
  let
    updated = amount + 10
  in
    updated

main :: Effect Unit
main = do
  let price = 50
  let returned = addTenLocally price
  logShow (Tuple returned price)
