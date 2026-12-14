module BoundedParameters (Token (..), largest) where

data Token = Token

largest :: Ord a => a -> a -> a
largest first second = if first >= second then first else second

-- Token has no Ord instance and is rejected at compile time:
-- invalid = largest Token Token -- No instance for (Ord Token)

main :: IO ()
main = do
  print (largest (7 :: Int) 12)
  putStrLn (largest "apple" "pear")
