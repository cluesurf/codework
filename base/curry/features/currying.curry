module Currying (multiply, double) where

multiply :: Int -> Int -> Int
multiply a b = a * b

double :: Int -> Int
double = multiply 2

main :: IO ()
main = print (double 9)
