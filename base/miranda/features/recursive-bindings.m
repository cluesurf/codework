|| Local bindings inside a where block are mutually and self-recursive
result :: num
result = factorial 5
  where
    factorial 0 = 1
    factorial n = n * factorial (n - 1)
