module CustomPrecedence ((+++)) where

infixl 7 +++

(+++) :: Int -> Int -> Int
a +++ b = a * b + 1

main :: IO ()
main = do
  print (1 + 2 +++ 3)
  print (2 +++ 3 + 1)
