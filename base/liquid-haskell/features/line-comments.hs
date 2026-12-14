module LineComments (doubleValue) where

-- Multiply the input by 2 using a verified linear refinement.
{-@ doubleValue :: n:Int -> { v:Int | v == 2 * n } @-}
doubleValue :: Int -> Int
doubleValue n = 2 * n -- multiply n by 2

main :: IO ()
main = do
  print (doubleValue 6)
  print (doubleValue (-3))
