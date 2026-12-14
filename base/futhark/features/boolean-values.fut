def is_ready : bool = true
def has_error : bool = false

entry main : (bool, bool, bool) =
  -- Booleans are strictly distinct from integers; `1 && true` fails typechecking.
  ( is_ready && !has_error
  , !is_ready || has_error
  , false || (3i64 > 5i64)
  )
