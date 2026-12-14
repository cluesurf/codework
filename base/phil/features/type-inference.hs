module TypeInference (sumDoubled, total) where

-- Workaround: Phil checks explicit boundary signatures while deducing
-- local bindings (doubled, result) without redundant type annotations.
sumDoubled :: [Int] -> Int
sumDoubled items =
  let doubled = map (* 2) items
      result = sum doubled
   in result

total :: Int
total = sumDoubled [1, 2, 3]
