module InfixApplication (divides) where

divides :: Int -> Int -> Bool
divides a b = b `mod` a == 0

main :: IO ()
main = do
  print (3 `divides` 12)
  print (5 `divides` 12)
