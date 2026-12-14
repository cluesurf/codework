module CustomPrecedence ((+++), exampleOne, exampleTwo) where

infixl 7 +++

{-@ (+++) :: Int -> Int -> Int @-}
(+++) :: Int -> Int -> Int
a +++ b = a * b + 1

exampleOne :: Int
exampleOne = 1 + 2 +++ 3

exampleTwo :: Int
exampleTwo = 2 +++ 3 + 1

main :: IO ()
main = do
  print exampleOne
  print exampleTwo
