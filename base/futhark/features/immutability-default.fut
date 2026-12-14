-- All `let` bindings in Futhark are immutable; iterative updates use `loop`.
def binding_demo : (i64, i64, i64) =
  let base = 10i64
  let next = base + 5
  let count = loop current = 0i64 for _i < 2 do current + 1
  in (base, next, count)

entry main : (i64, i64, i64) =
  binding_demo
