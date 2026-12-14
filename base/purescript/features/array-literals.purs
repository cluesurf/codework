module ArrayLiterals (primes, inspectPrimes, main) where

import Prelude

import Data.Array (head, last, length)
import Data.Maybe (fromMaybe)
import Data.Tuple.Nested (type (/\), (/\))
import Effect (Effect)
import Effect.Console (logShow)

primes :: Array Int
primes = [ 2, 3, 5, 7, 11 ]

inspectPrimes :: Int /\ Int /\ Int
inspectPrimes =
  length primes /\ fromMaybe 0 (head primes) /\ fromMaybe 0 (last primes)

main :: Effect Unit
main = logShow inspectPrimes
