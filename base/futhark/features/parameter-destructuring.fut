type point = {x: i64, y: i64}

def manhattan ({x, y}: point) : i64 =
  i64.abs x + i64.abs y

entry main : (i64, i64) =
  (manhattan {x = -3, y = 4}, manhattan {x = 0, y = 5})
