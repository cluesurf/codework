module BlockScope (blockScopeDemo, main) where

import Prelude

import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (logShow)

blockScopeDemo :: Tuple Int Int
blockScopeDemo =
  let
    total = 10
    innerTotal =
      let
        total = 25
      in
        total
  in
    Tuple innerTotal total

main :: Effect Unit
main = logShow blockScopeDemo
