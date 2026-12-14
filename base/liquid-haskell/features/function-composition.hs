module FunctionComposition (increment, square, composed) where

increment :: Int -> Int
increment x = x + 1

square :: Int -> Int
square x = x * x

composed :: Int -> Int
composed = square . increment

main :: IO ()
main = print (composed 4)
