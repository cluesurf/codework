-- Static uniqueness and aliasing rules provide memory safety without GC.
def sum_slice [n] (xs: [n]i64) : i64 =
  reduce (+) 0 xs

entry main : (i64, i64) =
  let owned = copy [2i64, 4i64, 6i64]
  let total = sum_slice owned
  let grown = owned ++ [8i64]
  in (total, length grown)
