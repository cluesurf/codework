module ArbitraryPrecisionIntegers (twoTo100, factorial) where

twoTo100 :: Integer
twoTo100 = 2 ^ (100 :: Int)

{-@ factorial :: n:{ k:Integer | k >= 0 } -> { v:Integer | v >= 1 } / [n] @-}
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

main :: IO ()
main = do
  print twoTo100
  print (factorial 30)
