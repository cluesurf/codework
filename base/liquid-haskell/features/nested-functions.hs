module NestedFunctions (hypotenuse) where

hypotenuse :: Double -> Double -> Double
hypotenuse width height = sqrt (square width + square height)
  where
    square :: Double -> Double
    square value = value * value

main :: IO ()
main = do
  print (hypotenuse 3.0 4.0)
  print (hypotenuse 5.0 12.0)
