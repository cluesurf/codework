type node [n] = #node [1]u8 [n]i64

entry main : (bool, bool) =
  let first : node [2] = #node "a" [1, 2]
  let equal_copy : node [2] = #node "a" [1, 2]
  let different : node [2] = #node "a" [1, 3]
  in (first == equal_copy, first == different)
