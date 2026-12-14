let unpackPair = (pair: (int, int)): (int, int) => {
  let (x, y) = pair
  (x, y)
}

// A refutable binding like `let Some(v) = opt` is rejected as non-exhaustive;
// handle optional values explicitly with `switch`.
let unwrapOrZero = (opt: option<int>): int =>
  switch opt {
  | Some(v) => v
  | None => 0
  }

let (x, y) = unpackPair((2, 5))
assert(x == 2 && y == 5)
assert(unwrapOrZero(Some(9)) == 9 && unwrapOrZero(None) == 0)
Console.log((x, y, unwrapOrZero(Some(9))))
