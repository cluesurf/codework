module FunctionComposition (increment, square, incrementThenSquare) where

increment :: Int -> Int
increment x = x + 1

square :: Int -> Int
square x = x * x

incrementThenSquare :: Int -> Int
incrementThenSquare = square . increment

main :: IO ()
main = print (incrementThenSquare 4)
