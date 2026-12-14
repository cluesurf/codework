data Shape
  = Circle Double
  | Rect Double Double

area :: Shape -> Double
area shape = case shape of
  Circle r -> pi * r * r
  Rect w h -> w * h

main :: IO ()
main = print (area (Circle 3.0), area (Rect 4.0 5.0))
