def base : i64 = 10

def add_base (x: i64) : i64 =
  x + base

def caller : i64 =
  let base = 100i64
  let _shadowed = base
  in add_base 5

entry main : i64 =
  caller
