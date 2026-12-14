module [Point2D, sum_point]

# Closed record type: accepts exactly `{ x, y }` and rejects extra fields like `z`.
Point2D : { x : I64, y : I64 }

sum_point : Point2D -> I64
sum_point = |point|
    point.x + point.y

# `sum_point({ x: 3, y: 4, z: 5 })` is rejected at compile time.
expect sum_point({ x: 3, y: 4 }) == 7
