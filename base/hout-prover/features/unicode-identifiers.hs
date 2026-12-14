circleArea :: Double -> Double
circleArea radius =
  let π = 3.14159
      δ = radius * radius
   in π * δ

main :: IO ()
main = print (circleArea 2.0)
