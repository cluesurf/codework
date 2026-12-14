module AnonymousFunctions (makeAdder, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

makeAdder :: Int -> (Int -> Int)
makeAdder step = \value -> value + step

main :: Effect Unit
main = do
  let addFive = makeAdder 5
  let addTen = makeAdder 10
  logShow (addFive 7)
  logShow (addTen 3)
