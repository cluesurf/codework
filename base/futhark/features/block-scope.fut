def block_scope_demo : (i64, i64) =
  let total = 10i64
  let inner_total =
    (let total = 25i64
     in total)
  in (inner_total, total)

entry main : (i64, i64) =
  block_scope_demo
