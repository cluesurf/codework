def pair_identity : (i64, [2]u8) =
  let id x = x
  in (id 42i64, id "ok")

entry main : (i64, [2]u8) =
  pair_identity
