-- Uses Data.Complex from the standard base library.
module ComplexNumbers (firstVal, secondVal) where

import Data.Complex (Complex ((:+)), magnitude)

firstVal :: Complex Double
firstVal = 3.0 :+ 4.0

secondVal :: Complex Double
secondVal = 1.0 :+ (-2.0)

main :: IO ()
main = do
  print (firstVal + secondVal)
  print (firstVal * secondVal)
  print (magnitude firstVal)
