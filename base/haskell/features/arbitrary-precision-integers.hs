module ArbitraryPrecisionIntegers (twoTo100, factorial) where

twoTo100 :: Integer
twoTo100 = 2 ^ (100 :: Int)

factorial :: Integer -> Integer
factorial n = product [1 .. n]

main :: IO ()
main = do
  print twoTo100
  print (factorial 30)
