module TypeAliases

open FStar.Real

type point2d = real & real

let manhattan (p : point2d) : real =
  let (x, y) = p in
  x +. y

let origin_distance : real = manhattan (3.0R, 4.0R)
