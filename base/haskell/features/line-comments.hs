module LineComments (doubleValue) where

-- Compute twice the supplied integer.
doubleValue :: Int -> Int
doubleValue n =
  2 * n -- Multiply input by 2

main :: IO ()
main = do
  print (doubleValue 6)
  print (doubleValue (-3))
