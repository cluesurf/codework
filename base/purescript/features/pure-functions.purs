module PureFunctions (squareSum, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- Pure signature rejects console I/O or mutable Ref effects at compile time.
squareSum :: Int -> Int -> Int
squareSum a b = a * a + b * b

main :: Effect Unit
main = logShow (squareSum 3 4)
