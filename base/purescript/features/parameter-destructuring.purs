module ParameterDestructuring (manhattan, main) where

import Prelude

import Data.Ord (abs)
import Effect (Effect)
import Effect.Console (logShow)

manhattan :: { x :: Int, y :: Int } -> Int
manhattan { x, y } = abs x + abs y

main :: Effect Unit
main = do
  logShow (manhattan { x: -3, y: 4 })
  logShow (manhattan { x: 0, y: 5 })
