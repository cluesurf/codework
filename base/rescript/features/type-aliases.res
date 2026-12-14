type point2D = (float, float)

let manhattan = ((x, y): point2D): float => Math.abs(x) +. Math.abs(y)

let distance = manhattan((3.0, 4.0))
assert(distance == 7.0)
Console.log(distance)
