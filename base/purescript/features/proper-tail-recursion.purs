module ProperTailRecursion (sumTo, main) where

import Prelude

import Data.Int (toNumber)
import Effect (Effect)
import Effect.Console (logShow)

-- PureScript compiles direct self-tail calls into constant-stack loops.
-- Number holds exact integer sums beyond 32-bit Int up to 2^53.
sumTo :: Int -> Number -> Number
sumTo n acc
  | n <= 0 = acc
  | otherwise = sumTo (n - 1) (acc + toNumber n)

main :: Effect Unit
main = logShow (sumTo 100000 0.0)
