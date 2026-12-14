module PointFreeDefinitions (square, sumOfSquares, main) where

import Prelude

import Data.Foldable (sum)
import Effect (Effect)
import Effect.Console (logShow)

square :: Int -> Int
square x = x * x

sumOfSquares :: Array Int -> Int
sumOfSquares = sum <<< map square

main :: Effect Unit
main = do
  logShow (sumOfSquares [ 1, 2, 3, 4 ])
  logShow (sumOfSquares [ 3, 4 ])
