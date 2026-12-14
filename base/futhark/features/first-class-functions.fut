def add_one (x: i64) : i64 = x + 1
def square (x: i64) : i64 = x * x

-- Functions are first-class values in lifted tuples and records (arrays
-- disallow function elements so compilation can defunctionalize statically).
def apply_all ((first, second): (i64 -> i64, i64 -> i64)) (seed: i64) : i64 =
  second (first seed)

entry main : i64 =
  let operations = (add_one, square)
  in apply_all operations 3
