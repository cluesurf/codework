module FloatingPointNumbers (circleArea) where

circleArea :: Double -> Double
circleArea radius = 3.141592653589793 * radius * radius

main :: IO ()
main = do
  let posInf = 1.0 / 0.0 :: Double
      notANum = 0.0 / 0.0 :: Double
  print (circleArea 2.5)
  print (posInf, isInfinite posInf)
  print (isNaN notANum, notANum /= notANum)
