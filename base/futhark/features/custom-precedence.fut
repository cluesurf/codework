-- Futhark derives user-defined operator precedence from the longest built-in
-- prefix: `*++` inherits `*` precedence, binding tighter than `+`.
def (*++) (a: i64) (b: i64) : i64 =
  a * b + 1

entry main : (i64, i64) =
  let first = 1 + 2 *++ 3
  let second = 2 *++ 3 + 1
  in (first, second)
