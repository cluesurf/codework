module ForComprehensions

evenSumPairs : List Int -> List Int -> List (Int, Int)
evenSumPairs xs ys = do
  x <- xs
  y <- ys
  guard (mod (x + y) 2 == 0)
  pure (x, y)

pairs : List (Int, Int)
pairs = evenSumPairs [1, 2, 3] [10, 20]
