-- | Double a signed 64-bit integer.
--
-- Parameters:
-- * `n` - input integer to scale by two.
--
-- Returns `2 * n`.
def double (n: i64) : i64 =
  n * 2

entry main : i64 =
  double 6
