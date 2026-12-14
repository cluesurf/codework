def update_slot [n] (arr: *[n]i64) (index: i64) (value: i64) : *[n]i64 =
  arr with [index] = value

entry main : [3]i64 =
  let initial = copy [10i64, 20i64, 30i64]
  let updated = update_slot initial 1 99
  -- Using `initial` after consumption is a compile-time uniqueness violation.
  in updated
