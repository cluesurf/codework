let comparePair = (x: int, y: int): string =>
  switch (x, y) {
  | (a, b) if a == b => "equal"
  | (a, b) if a > b => "greater"
  | _ => "less"
  }

assert(comparePair(3, 3) == "equal")
assert(comparePair(5, 2) == "greater")
assert(comparePair(1, 4) == "less")
Console.log((comparePair(3, 3), comparePair(5, 2), comparePair(1, 4)))
