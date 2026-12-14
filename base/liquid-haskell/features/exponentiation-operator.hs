module ExponentiationOperator (rightAssoc, negatedPower, threeToFour) where

rightAssoc :: Int
rightAssoc = 2 ^ (3 :: Int) ^ (2 :: Int)

negatedPower :: Int
negatedPower = -2 ^ (2 :: Int)

threeToFour :: Int
threeToFour = 3 ^ (4 :: Int)

main :: IO ()
main = do
  print rightAssoc
  print negatedPower
  print threeToFour
