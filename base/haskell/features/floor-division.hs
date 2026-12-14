module FloorDivision (floorExamples) where

floorExamples :: (Int, Int, Int, Int)
floorExamples =
  ( 7 `div` 2,
    (-7) `div` 2,
    (-7) `div` (-2),
    (-7) `quot` 2
  )

main :: IO ()
main = print floorExamples
