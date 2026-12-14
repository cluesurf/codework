module TypeInference (sumDoubled) where

sumDoubled :: Int
sumDoubled =
  let items   = [1, 2, 3]
      doubled = map (* 2) items
      total   = sum doubled
   in total

main :: IO ()
main = print sumDoubled
