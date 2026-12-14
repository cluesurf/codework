module FloatingPointNumbers (circleArea) where

circleArea :: Double -> Double
circleArea radius = 3.141592653589793 * radius * radius

main :: IO ()
main = do
  let posInf = 1.0 / 0.0 :: Double
      nanVal = 0.0 / 0.0 :: Double
  print (circleArea 2.5)
  print posInf
  print (isNaN nanVal, nanVal == nanVal)
