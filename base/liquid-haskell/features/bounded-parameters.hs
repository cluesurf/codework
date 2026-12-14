module BoundedParameters (largest, Token (..)) where

largest :: Ord a => a -> a -> a
largest first second =
  if first >= second then first else second

data Token = Token

-- Rejected at compile time because Token has no Ord instance:
-- badLargest = largest Token Token

main :: IO ()
main = do
  print (largest (7 :: Int) 12)
  putStrLn (largest "apple" "pear")
