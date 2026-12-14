module BidirectionalChecking (applyToTen) where

applyToTen :: (Int -> Int) -> Int
applyToTen fn = fn 10

main :: IO ()
main = do
  print (applyToTen (\x -> x + 1))
  print (applyToTen (\x -> x * 2))
