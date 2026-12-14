module TypeInference (total) where

total =
  let items = [1, 2, 3]
      doubled = map (* 2) items
   in sum doubled
