module ArrayLiterals

import Data.List

primes : List Int
primes = [2, 3, 5, 7, 11]

inspectPrimes : (Nat, Maybe Int, Maybe Int)
inspectPrimes = (length primes, head' primes, last' primes)
