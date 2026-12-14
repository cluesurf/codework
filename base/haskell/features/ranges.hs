module Ranges (sumEvenRange) where

sumEvenRange :: Int -> Int -> Int -> Int
sumEvenRange start stop step = sum [start, start + step .. stop]

main :: IO ()
main = print (sumEvenRange 2 10 2)
