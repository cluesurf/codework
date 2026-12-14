-- Both `&&` and `||` short-circuit so guarded expressions are skipped safely.
def safe_divides (divisor: i64) (dividend: i64) : bool =
  divisor != 0 && (dividend % divisor == 0)

def guard_right : bool =
  true || assert false true

entry main : (bool, bool, bool) =
  (safe_divides 0 10, safe_divides 2 10, guard_right)
