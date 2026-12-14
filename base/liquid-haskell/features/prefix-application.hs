module PrefixApplication (computeScaled) where

computeScaled :: Int -> Int -> Int -> Int
computeScaled a b c = (*) ((+) a b) c

main :: IO ()
main = do
  print (computeScaled 3 4 5)
  print (computeScaled 2 6 3)
