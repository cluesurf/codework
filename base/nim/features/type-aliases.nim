type Point2D = (float, float)

proc manhattan(p: Point2D): float =
  abs(p[0]) + abs(p[1])

echo manhattan((3.0, 4.0))
