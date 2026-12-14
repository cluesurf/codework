module FunctionComposition (increment, square, squareAfterIncrement) where

increment :: Int -> Int
increment x = x + 1

square :: Int -> Int
square x = x * x

squareAfterIncrement :: Int -> Int
squareAfterIncrement = square . increment

main :: IO ()
main = print (squareAfterIncrement 4)
