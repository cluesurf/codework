module ArrayLiterals (primes, inspectPrimes) where

{-@ primes :: { v:[Int] | len v == 5 } @-}
primes :: [Int]
primes = [2, 3, 5, 7, 11]

inspectPrimes :: (Int, Int, Int)
inspectPrimes = (length primes, head primes, last primes)

main :: IO ()
main = print inspectPrimes
