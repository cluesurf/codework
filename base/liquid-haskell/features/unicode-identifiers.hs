module UnicodeIdentifiers (circleArea) where

circleArea :: Double -> Double
circleArea radius =
  let π = 3.14159
      δ = radius * radius
   in π * δ

main :: IO ()
main = do
  print (circleArea 2.0)
  print (circleArea 1.0)
