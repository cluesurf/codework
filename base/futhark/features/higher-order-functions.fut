def apply_twice 'a (f: a -> a) (value: a) : a =
  f (f value)

entry main : (i64, i64) =
  (apply_twice (\x -> x + 3) 4, apply_twice (\x -> x * 2) 3)
