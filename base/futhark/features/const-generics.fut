type fixed_vec [n] 't = [n]t

def vec_length [n] 't (_: fixed_vec [n] t) : i64 =
  n

def safe_head [n] 't (xs: fixed_vec [n] t) : t =
  assert (n > 0) xs[0]

entry main : (i64, i64) =
  let vec : fixed_vec [3] i64 = [1, 2, 3]
  in (vec_length vec, safe_head vec)
