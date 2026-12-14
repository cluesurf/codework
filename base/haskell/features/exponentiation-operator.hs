module ExponentiationOperator (rightAssoc, negatedPower, threeToFour) where

rightAssoc :: Integer
rightAssoc = 2 ^ (3 :: Int) ^ (2 :: Int)

negatedPower :: Integer
negatedPower = -2 ^ (2 :: Int)

threeToFour :: Integer
threeToFour = 3 ^ (4 :: Int)

main :: IO ()
main = print (rightAssoc, negatedPower, threeToFour)
