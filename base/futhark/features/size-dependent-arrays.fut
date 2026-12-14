def dot [n] (a: [n]f64) (b: [n]f64) : f64 =
  reduce (+) 0.0 (map2 (*) a b)

entry main : f64 =
  -- Calling `dot [1.0, 2.0] [3.0, 4.0, 5.0]` fails at compile time (2 != 3).
  dot [1.0, 2.0] [3.0, 4.0]
