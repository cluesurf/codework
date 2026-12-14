module ComplexNumbers (firstNumber, secondNumber, complexDemo) where

import Data.Complex (Complex ((:+)), magnitude)

firstNumber :: Complex Double
firstNumber = 3 :+ 4

secondNumber :: Complex Double
secondNumber = 1 :+ (-2)

complexDemo :: (Complex Double, Complex Double, Double)
complexDemo =
  ( firstNumber + secondNumber,
    firstNumber * secondNumber,
    magnitude firstNumber
  )

main :: IO ()
main = print complexDemo
