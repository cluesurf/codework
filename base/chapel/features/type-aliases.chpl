type Point2D = (real, real);

proc manhattan(p: Point2D): real {
  return abs(p(0)) + abs(p(1));
}

const rawTuple = (3.0, 4.0);
assert(manhattan(rawTuple) == 7.0);
writeln(manhattan(rawTuple));
