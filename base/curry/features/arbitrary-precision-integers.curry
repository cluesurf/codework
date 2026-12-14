module ArbitraryPrecisionIntegers (twoTo100, factorial) where

-- Curry's built-in Int type supports arbitrary-precision arithmetic.
twoTo100 :: Int
twoTo100 = 2 ^ 100

factorial :: Int -> Int
factorial n
  | n <= 1    = 1
  | otherwise = n * factorial (n - 1)

main :: IO ()
main = do
  print twoTo100
  print (factorial 30)
