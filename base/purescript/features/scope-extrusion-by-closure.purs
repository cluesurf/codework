module ScopeExtrusionByClosure (makeAdder, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

makeAdder :: Int -> (Int -> Int)
makeAdder offset = \value -> value + offset

main :: Effect Unit
main = do
  let addSeven = makeAdder 7
  let addTen = makeAdder 10
  logShow (addSeven 5)
  logShow (addTen 5)
