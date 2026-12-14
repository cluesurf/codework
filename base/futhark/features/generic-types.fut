def first_or_default [n] 't (items: [n]t) (fallback: t) : t =
  if n > 0 then items[0] else fallback

entry main : (i64, [4]u8) =
  let empty : [0][4]u8 = []
  in (first_or_default [10i64, 20i64] 0i64, first_or_default empty "none")
