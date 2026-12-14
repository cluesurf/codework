module FloatingPointNumbers (circleArea, posInfinity, notANumber, isNanValue) where

circleArea :: Float -> Float
circleArea radius = 3.141592653589793 * radius * radius

posInfinity :: Float
posInfinity = 1.0 / 0.0

notANumber :: Float
notANumber = 0.0 / 0.0

isNanValue :: Bool
isNanValue = notANumber /= notANumber

main :: IO ()
main = do
  print (circleArea 2.5)
  print posInfinity
  print isNanValue
