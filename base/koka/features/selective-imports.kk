// Qualify stats under alias `s` and expose only `min` and `max` locally, omitting `abs`.
module selective-imports

import s = stats

pub fun min(a : int, b : int) : int
  s/min(a, b)

pub fun max(a : int, b : int) : int
  s/max(a, b)

// `abs(-3)` is not brought into unqualified scope and fails to compile if referenced.
pub fun main()
  println(min(3, 7))
  println(max(3, 7))
