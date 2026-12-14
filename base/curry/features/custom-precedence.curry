module CustomPrecedence ((+++), leftAdd, rightAdd) where

infixl 7 +++

(+++) :: Int -> Int -> Int
a +++ b = a * b + 1

leftAdd :: Int
leftAdd = 1 + 2 +++ 3

rightAdd :: Int
rightAdd = 2 +++ 3 + 1

main :: IO ()
main = do
  print leftAdd
  print rightAdd
