module ExactRationals (rationalSum, rationalProduct) where

import Data.Ratio (Rational, (%))

rationalSum :: Rational
rationalSum = (1 % 3) + (1 % 6)

rationalProduct :: Rational
rationalProduct = (2 % 3) * (9 % 4)

main :: IO ()
main = do
  print rationalSum
  print rationalProduct
