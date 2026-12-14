|| Hindley-Milner type inference deduces list and numeric types without annotations
result = sum doubled
  where
    nums    = [1, 2, 3]
    doubled = map (* 2) nums
