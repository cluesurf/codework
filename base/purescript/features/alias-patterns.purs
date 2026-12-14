module AliasPatterns (inspect, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

inspect :: Tuple Int Int -> Tuple Int (Tuple Int Int)
inspect whole@(Tuple x y) = Tuple (x + y) whole

main :: Effect Unit
main = do
  logShow (inspect (Tuple 3 7))
  logShow (inspect (Tuple 0 5))
