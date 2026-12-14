type point = {x: i64, y: i64}

def destructure_demo : (i64, i64, [3]u8, i64) =
  let origin : point = {x = 3, y = 4}
  let pair = ("Ada", 42i64)
  let ({x, y}, (name, score)) = (origin, pair)
  in (x, y, name, score)

entry main : (i64, i64, [3]u8, i64) =
  destructure_demo
