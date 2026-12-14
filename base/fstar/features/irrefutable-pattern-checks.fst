module IrrefutablePatternChecks

let unpack_pair (pair : int & int) : int & int =
  let (x, y) = pair in
  (x, y)

// Writing `let Some v = opt in v` fails compile-time checking because
// `Some` is refutable on `option`; refutable shapes require `match`.

let verify_irrefutable () : Lemma (unpack_pair (2, 5) == (2, 5)) = ()
