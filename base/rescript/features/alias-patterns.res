let inspect = (pair: (int, int)): (int, (int, int)) =>
  switch pair {
  | (x, y) as whole => (x + y, whole)
  }

assert(inspect((3, 7)) == (10, (3, 7)))
assert(inspect((0, 5)) == (5, (0, 5)))
Console.log((inspect((3, 7)), inspect((0, 5))))
