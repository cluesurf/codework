module Ranges

sumEvenRange : Int -> Int -> Int -> Int
sumEvenRange start stop step = sum [start, start + step .. stop]

evenSum : Int
evenSum = sumEvenRange 2 10 2
