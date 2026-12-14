module Assertions (positiveRatio) where

import Control.Exception (assert)

-- Static precondition in Liquid Haskell paired with runtime assert.
{-@ positiveRatio :: Int -> { d:Int | d > 0 } -> Int @-}
positiveRatio :: Int -> Int -> Int
positiveRatio numerator denominator =
  assert (denominator > 0) (numerator `div` denominator)

-- Statically rejected by Liquid Haskell and trapped by assert at runtime:
-- badRatio = positiveRatio 10 0

main :: IO ()
main = print (positiveRatio 10 2)
