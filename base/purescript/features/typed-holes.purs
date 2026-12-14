module TypedHoles (applyTwice, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- Replacing (f x) with ?hole makes purs report:
--   Hole 'hole' has the inferred type Int
--   In scope: f :: Int -> Int, x :: Int
applyTwice :: (Int -> Int) -> Int -> Int
applyTwice f x = f (f x)

main :: Effect Unit
main = logShow (applyTwice (_ + 3) 4)
