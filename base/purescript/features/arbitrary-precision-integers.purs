-- Uses purescript-bigints (`Data.BigInt`) for exact arbitrary-precision math.
module ArbitraryPrecisionIntegers (twoTo100, factorial, main) where

import Prelude

import Data.BigInt (BigInt, fromInt, pow, toString)
import Effect (Effect)
import Effect.Console (log)

twoTo100 :: BigInt
twoTo100 = pow (fromInt 2) (fromInt 100)

factorial :: Int -> BigInt
factorial n = go n (fromInt 1)
  where
  go k acc
    | k <= 1 = acc
    | otherwise = go (k - 1) (acc * fromInt k)

main :: Effect Unit
main = do
  log (toString twoTo100)
  log (toString (factorial 30))
