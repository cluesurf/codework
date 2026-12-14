module LineComments (doubleValue) where

-- Double an integer input and return the scaled result.
doubleValue :: Int -> Int
doubleValue n = 2 * n -- multiply the argument by 2

main :: IO ()
main = do
  print (doubleValue 6)
  print (doubleValue (-3))
