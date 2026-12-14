type maybe_i64 = #some i64 | #none

def sum_pair (pair: (i64, i64)) : i64 =
  let (x, y) = pair
  in x + y

def unwrap_or (opt: maybe_i64) (fallback: i64) : i64 =
  -- Writing `let #some v = opt` fails at compile time as a refutable pattern.
  match opt
  case #some v -> v
  case #none -> fallback

entry main : (i64, i64) =
  (sum_pair (2, 5), unwrap_or (#some 7) 0)
