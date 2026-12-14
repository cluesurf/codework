module Assertions (positiveRatio) where

import Control.Exception (assert)

positiveRatio :: Int -> Int -> Int
positiveRatio numerator denominator =
  assert (denominator > 0) (numerator `div` denominator)

main :: IO ()
main = print (positiveRatio 10 2)
